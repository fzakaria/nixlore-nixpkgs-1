From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-docs: init at 1.4.309
Date: Wed, 18 Jun 2025 15:40:21 +0000
Message-ID: <417895.patch.faca6e33a68f@nixpkgs.nixlore.dev>
In-Reply-To: <417895@nixpkgs.nixlore.dev>
References: <417895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417895/commits/faca6e33a68f948984587fb3ac95cce496ab6338
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vulkan-docs/add-man3-target.patch      | 105 ++++++++++++++++++
 pkgs/by-name/vu/vulkan-docs/all-extensions.py |   4 +
 .../vu/vulkan-docs/no-internal-katex.patch    |  72 ++++++++++++
 pkgs/by-name/vu/vulkan-docs/package.nix       |  96 ++++++++++++++++
 .../remove-escape-string-regexp.patch         |  21 ++++
 5 files changed, 298 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulkan-docs/add-man3-target.patch
 create mode 100644 pkgs/by-name/vu/vulkan-docs/all-extensions.py
 create mode 100644 pkgs/by-name/vu/vulkan-docs/no-internal-katex.patch
 create mode 100644 pkgs/by-name/vu/vulkan-docs/package.nix
 create mode 100644 pkgs/by-name/vu/vulkan-docs/remove-escape-string-regexp.patch

diff --git a/pkgs/by-name/vu/vulkan-docs/add-man3-target.patch b/pkgs/by-name/vu/vulkan-docs/add-man3-target.patch
new file mode 100644
index 000000000000..40957c83ab4b
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-docs/add-man3-target.patch
@@ -0,0 +1,105 @@
+diff --git a/Makefile b/Makefile
+index 0d493cf7..dfe45ba6 100644
+--- a/Makefile
++++ b/Makefile
+@@ -60,6 +60,7 @@ IMAGEOPTS = inline
+ #  manhtml - HTML5 single-page reference guide - NOT SUPPORTED
+ #  manpdf - PDF reference guide - NOT SUPPORTED
+ #  manhtmlpages - HTML5 separate per-feature refpages
++#  man3pages - man3 separate per-feature refpages
+ #  allchecks - checks for style guide compliance, XML consistency,
+ #   internal link validity, and other easy to catch errors.
+ 
+@@ -69,7 +70,7 @@ alldocs: allspecs allman proposals
+ 
+ allspecs: html pdf styleguide registry
+ 
+-allman: manhtmlpages
++allman: manhtmlpages man3pages
+ 
+ # Invokes all the automated checks, but CHECK_XREFS can be set to empty
+ # on the command line to avoid building an HTML spec target.
+@@ -618,13 +619,24 @@ manhtmlpages: $(REFPATH)/apispec.adoc $(GENDEPENDS)
+ 	$(QUIET) echo "manhtmlpages: building HTML refpages with these options:"
+ 	$(QUIET) echo $(ASCIIDOC) -b html5 $(ADOCOPTS) $(ADOCHTMLOPTS) \
+ 	    $(ADOCREFOPTS) -d manpage -o REFPAGE.html REFPAGE.adoc
+-	$(MAKE) $(SUBMAKEOPTIONS) -e buildmanpages
++	$(MAKE) $(SUBMAKEOPTIONS) -e buildmanhtmlpages
++
++man3pages: $(REFPATH)/apispec.adoc $(GENDEPENDS)
++	$(QUIET) echo "man3pages: building man3 refpages with these options:"
++	$(QUIET) echo $(ASCIIDOC) -b manpage $(ADOCOPTS) $(ADOCHTMLOPTS) \
++	    $(ADOCREFOPTS) -d manpage -o REFPAGE.html REFPAGE.adoc
++	$(MAKE) $(SUBMAKEOPTIONS) -e buildman3pages
+ 
+ # Build the individual refpages, then the symbolic links from aliases
+ MANHTMLDIR  = $(OUTDIR)/man/html
+ MANHTML     = $(MANSOURCES:$(REFPATH)/%.adoc=$(MANHTMLDIR)/%.html)
+-buildmanpages: $(MANHTML)
+-	$(MAKE) $(SUBMAKEOPTIONS) -e manaliases
++buildmanhtmlpages: $(MANHTML)
++	$(MAKE) $(SUBMAKEOPTIONS) -e manhtmlaliases
++
++MAN3DIR 	= $(OUTDIR)/man/man3
++MAN3    	= $(MANSOURCES:$(REFPATH)/%.adoc=$(MAN3DIR)/%.3)
++buildman3pages: $(MAN3)
++	$(MAKE) $(SUBMAKEOPTIONS) -e man3aliases
+ 
+ # Asciidoctor options to build refpages
+ #
+@@ -652,6 +664,16 @@ $(MANHTMLDIR)/%.html: $(REFPATH)/%.adoc $(GENDEPENDS) $(KATEXINSTDIR)
+ 	    $(TRANSLATEMATH) $@ ; \
+ 	fi
+ 
++$(MAN3DIR)/%.3: KATEXDIR = ../../katex
++$(MAN3DIR)/%.3: $(REFPATH)/%.adoc $(GENDEPENDS) $(KATEXINSTDIR)
++	$(VERYQUIET)echo "Building $@ from $< using default options"
++	$(VERYQUIET)$(MKDIR) $(MAN3DIR)
++	$(VERYQUIET)$(ASCIIDOC) -b manpage $(ADOCOPTS) $(ADOCREFOPTS) \
++		-d manpage -o $@ $<
++	$(VERYQUIET)if egrep -q '\\[([]' $@ ; then \
++		$(TRANSLATEMATH) $@ ; \
++	fi
++
+ # The 'manhtml' and 'manpdf' targets are NO LONGER SUPPORTED by Khronos.
+ # They generate HTML5 and PDF single-file versions of the refpages.
+ # The generated refpage sources are included by $(REFPATH)/apispec.adoc,
+@@ -681,9 +703,13 @@ $(OUTDIR)/apispec.html: $(SPECVERSION) $(REFPATH)/apispec.adoc $(SVGFILES) $(GEN
+ # Create links for refpage aliases
+ 
+ MAKEMANALIASES = $(SCRIPTS)/makemanaliases.py
+-manaliases: $(PYAPIMAP)
++
++manhtmlaliases: $(PYAPIMAP)
+ 	$(PYTHON) $(MAKEMANALIASES) -genpath $(GENERATED) -refdir $(MANHTMLDIR)
+ 
++man3aliases: $(PYAPIMAP)
++	$(PYTHON) $(MAKEMANALIASES) -genpath $(GENERATED) -refdir $(MAN3DIR) -man3
++
+ # Antora-related targets
+ 
+ # Targets generated from the XML and registry processing scripts
+diff --git a/scripts/makemanaliases.py b/scripts/makemanaliases.py
+index 4d9102e6..e0c3b279 100755
+--- a/scripts/makemanaliases.py
++++ b/scripts/makemanaliases.py
+@@ -20,6 +20,8 @@ if __name__ == '__main__':
+                         required=True,
+                         help='Path to directory containing reference pages to symlink')
+ 
++    parser.add_argument('-man3', action='store_true', default=False, help='Set to true when dealing with man3 pages')
++
+     args = parser.parse_args()
+ 
+     # Look for apimap.py in the specified directory
+@@ -45,6 +47,10 @@ if __name__ == '__main__':
+ 
+         alias = f"{key}.html"
+         src = f"{api.alias[key]}.html"
++        if args.man3:
++            alias = f"{key}.3"
++            src = f"{api.alias[key]}.3"
++        
+ 
+         if not os.access(src, os.R_OK):
+             # This should not happen, but is possible if the api module is
diff --git a/pkgs/by-name/vu/vulkan-docs/all-extensions.py b/pkgs/by-name/vu/vulkan-docs/all-extensions.py
new file mode 100644
index 000000000000..b1cc035fed6e
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-docs/all-extensions.py
@@ -0,0 +1,4 @@
+import sys
+sys.path.insert(0, 'scripts')
+from extdependency import ApiDependencies
+print(" ".join(sorted(ApiDependencies().allExtensions())), end='')
diff --git a/pkgs/by-name/vu/vulkan-docs/no-internal-katex.patch b/pkgs/by-name/vu/vulkan-docs/no-internal-katex.patch
new file mode 100644
index 000000000000..993da2c2227e
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-docs/no-internal-katex.patch
@@ -0,0 +1,72 @@
+diff --git a/Makefile b/Makefile
+index c4fc6fb1..f5f1c044 100644
+--- a/Makefile
++++ b/Makefile
+@@ -320,14 +320,6 @@ COMMONDOCS     = $(SPECFILES) $(GENDEPENDS)
+ # Script to translate math on build time
+ TRANSLATEMATH = $(NODEJS) $(SCRIPTS)/translate_math.js $(KATEXSRCDIR)/katex.min.js
+ 
+-# Install katex in KATEXINSTDIR ($(OUTDIR)/katex) to be shared by all
+-# HTML targets.
+-# We currently only need the css and fonts, but copy all of KATEXSRCDIR anyway.
+-$(KATEXINSTDIR): $(KATEXSRCDIR)
+-	$(QUIET)$(MKDIR) $(KATEXINSTDIR)
+-	$(QUIET)$(RMRF)  $(KATEXINSTDIR)
+-	$(QUIET)$(CP) -rf $(KATEXSRCDIR) $(KATEXINSTDIR)
+-
+ # Spec targets
+ # There is some complexity to try and avoid short virtual targets like 'html'
+ # causing specs to *always* be regenerated.
+@@ -363,14 +355,14 @@ getchunker:
+ html: $(HTMLDIR)/vkspec.html $(SPECSRC) $(COMMONDOCS)
+ 
+ $(HTMLDIR)/vkspec.html: KATEXDIR = ../katex
+-$(HTMLDIR)/vkspec.html: $(SPECSRC) $(COMMONDOCS) $(KATEXINSTDIR)
++$(HTMLDIR)/vkspec.html: $(SPECSRC) $(COMMONDOCS)
+ 	$(QUIET)$(ASCIIDOC) -b html5 $(ADOCOPTS) $(ADOCHTMLOPTS) -o $@ $(SPECSRC)
+ 	$(QUIET)$(TRANSLATEMATH) $@
+ 
+ diff_html: $(HTMLDIR)/diff.html $(SPECSRC) $(COMMONDOCS)
+ 
+ $(HTMLDIR)/diff.html: KATEXDIR = ../katex
+-$(HTMLDIR)/diff.html: $(SPECSRC) $(COMMONDOCS) $(KATEXINSTDIR)
++$(HTMLDIR)/diff.html: $(SPECSRC) $(COMMONDOCS)
+ 	$(QUIET)$(ASCIIDOC) -b html5 $(ADOCOPTS) $(ADOCHTMLOPTS) \
+ 	    -a diff_extensions="$(DIFFEXTENSIONS)" \
+ 	    -r $(CONFIGS)/extension-highlighter.rb --trace \
+@@ -419,7 +411,7 @@ STYLEFILES = $(wildcard $(SPECDIR)/style/[A-Za-z]*.adoc)
+ styleguide: $(OUTDIR)/styleguide.html
+ 
+ $(OUTDIR)/styleguide.html: KATEXDIR = katex
+-$(OUTDIR)/styleguide.html: $(STYLESRC) $(STYLEFILES) $(GENDEPENDS) $(KATEXINSTDIR)
++$(OUTDIR)/styleguide.html: $(STYLESRC) $(STYLEFILES) $(GENDEPENDS)
+ 	$(QUIET)$(MKDIR) $(OUTDIR)
+ 	$(QUIET)$(ASCIIDOC) -b html5 $(ADOCOPTS) $(ADOCHTMLOPTS) -o $@ $(STYLESRC)
+ 	$(QUIET)$(TRANSLATEMATH) $@
+@@ -639,7 +631,7 @@ ADOCREFOPTS = -a cross-file-links -a refprefix='refpage.' -a isrefpage \
+ # Running translate_math.js on every refpage is slow and most of them
+ # do not contain math, so do a quick search for latexmath delimiters.
+ $(MANHTMLDIR)/%.html: KATEXDIR = ../../katex
+-$(MANHTMLDIR)/%.html: $(REFPATH)/%.adoc $(GENDEPENDS) $(KATEXINSTDIR)
++$(MANHTMLDIR)/%.html: $(REFPATH)/%.adoc $(GENDEPENDS)
+ 	$(VERYQUIET)echo "Building $@ from $< using default options"
+ 	$(VERYQUIET)$(MKDIR) $(MANHTMLDIR)
+ 	$(VERYQUIET)$(ASCIIDOC) -b html5 $(ADOCOPTS) $(ADOCHTMLOPTS) $(ADOCREFOPTS) \
+@@ -649,7 +641,7 @@ $(MANHTMLDIR)/%.html: $(REFPATH)/%.adoc $(GENDEPENDS) $(KATEXINSTDIR)
+ 	fi
+ 
+ $(MAN3DIR)/%.3: KATEXDIR = ../../katex
+-$(MAN3DIR)/%.3: $(REFPATH)/%.adoc $(GENDEPENDS) $(KATEXINSTDIR)
++$(MAN3DIR)/%.3: $(REFPATH)/%.adoc $(GENDEPENDS)
+ 	$(VERYQUIET)echo "Building $@ from $< using default options"
+ 	$(VERYQUIET)$(MKDIR) $(MAN3DIR)
+ 	$(VERYQUIET)$(ASCIIDOC) -b manpage $(ADOCOPTS) $(ADOCREFOPTS) \
+@@ -678,7 +670,7 @@ manhtml: $(OUTDIR)/apispec.html
+ 
+ $(OUTDIR)/apispec.html: KATEXDIR = katex
+ $(OUTDIR)/apispec.html: ADOCMISCOPTS =
+-$(OUTDIR)/apispec.html: $(SPECVERSION) $(REFPATH)/apispec.adoc $(SVGFILES) $(GENDEPENDS) $(KATEXINSTDIR)
++$(OUTDIR)/apispec.html: $(SPECVERSION) $(REFPATH)/apispec.adoc $(SVGFILES) $(GENDEPENDS)
+ 	$(QUIET)$(MKDIR) $(OUTDIR)
+ 	$(QUIET)$(ASCIIDOC) -b html5 -a html_spec_relative='html/vkspec.html' \
+ 	    $(ADOCOPTS) $(ADOCHTMLOPTS) -o $@ $(REFPATH)/apispec.adoc
diff --git a/pkgs/by-name/vu/vulkan-docs/package.nix b/pkgs/by-name/vu/vulkan-docs/package.nix
new file mode 100644
index 000000000000..8f651bceacc4
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-docs/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  asciidoctor-with-extensions,
+  hexapdf,
+  nodejs_24,
+  python3,
+  python3Packages,
+  nodePackages,
+  katex ? nodePackages.katex,
+  he ? nodePackages.he,
+  allExtensions ? true,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vulkan-docs";
+  version = "1.4.319";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "Vulkan-Docs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-euJSkdJtith+eeiYM3zYEmJx/4yaVqcBLU0NKjj83l0=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    asciidoctor-with-extensions
+    nodejs_24
+    python3
+    python3Packages.pyparsing
+    he
+    hexapdf
+  ];
+
+  patches = [
+    ./add-man3-target.patch
+    ./no-internal-katex.patch
+    ./remove-escape-string-regexp.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-quiet "KATEXDIR =" "KATEXDIR = ${katex}/lib/node_modules/katex/dist #"
+
+    substituteInPlace config/katex_replace/extension.rb \
+      --replace-warn "../katex/" "${katex}/lib/node_modules/katex/dist/"
+  '';
+
+  preBuild = toString (
+    lib.optional allExtensions ''
+      makeFlagsArray+=(EXTENSIONS="$(python3 ${./all-extensions.py})")
+    ''
+  );
+
+  makeFlags = [ "alldocs" ];
+
+  postBuild = ''
+    # replace html-style formatting and use known sections
+    substituteInPlace gen/out/man/man3/* \
+      --replace-quiet "<code>" "\fB" \
+      --replace-quiet "</code>" "\fP" \
+      --replace-quiet "<strong>" "\fI" \
+      --replace-quiet "<strong class=\"purple\">" "\fI" \
+      --replace-quiet "</strong>" "\fP" \
+      --replace-quiet "C SPECIFICATION" "SYNOPSIS"
+
+    # replace .URL with bold typesetting
+    find gen/out/man/man3 -type f -exec \
+      sed -i 's/\.URL "\(.*\)\.html" ".*" ".*"/\\fB\1\\fP/g' '{}' \;
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/man
+    mv gen/out/man/man3 $out/share/man/man3
+    mv gen/out $out/share/doc
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Vulkan API Specification and related tools";
+    homepage = "https://github.com/KhronosGroup/Vulkan-Docs";
+    license = with lib.licenses; [
+      # taken from https://github.com/KhronosGroup/Vulkan-Docs/blob/v1.4.318/LICENSE.adoc
+      asl20
+      cc-by-40
+      mit
+      mplus
+    ];
+    maintainers = [ lib.maintainers.evythedemon ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/vu/vulkan-docs/remove-escape-string-regexp.patch b/pkgs/by-name/vu/vulkan-docs/remove-escape-string-regexp.patch
new file mode 100644
index 000000000000..592fc760bebe
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-docs/remove-escape-string-regexp.patch
@@ -0,0 +1,21 @@
+diff --git a/scripts/translate_math.js b/scripts/translate_math.js
+index 758bfc31..40d90f65 100644
+--- a/scripts/translate_math.js
++++ b/scripts/translate_math.js
+@@ -7,7 +7,6 @@
+ 
+ const katex = require(process.argv[2]);
+ const fs = require("fs");
+-const escapeRegex = require("escape-string-regexp");
+ const he = require('he');
+ 
+ const filepath = process.argv[3];
+@@ -22,7 +21,7 @@ const delimiters = [
+                    ]
+ 
+ for( var delim of delimiters ) {
+-    const regex = new RegExp( escapeRegex(delim.left) + "([\\S\\s]*?)" + escapeRegex(delim.right), "g");
++    const regex = new RegExp( RegExp.escape(delim.left) + "([\\S\\s]*?)" + RegExp.escape(delim.right), "g");
+     html = html.replace( regex,
+         function(match, g1) {
+             return katex.renderToString( he.decode(g1, {'strict': true}), {displayMode: delim.display, output: 'html', strict: true} );
