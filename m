From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Mon, 30 Jun 2025 18:04:45 +0000
Message-ID: <421305.patch.06f793578812@nixpkgs.nixlore.dev>
In-Reply-To: <421305@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305/commits/06f7935788124a58f853891e9e0657f8ec89aefc
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/acl-org/aclpubcheck
---
 pkgs/by-name/ac/aclpubcheck/package.nix       | 50 +++++++++++++++++++
 pkgs/by-name/ac/aclpubcheck/test/default.nix  | 29 +++++++++++
 .../ac/aclpubcheck/test/expected-output.txt   | 28 +++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ac/aclpubcheck/package.nix
 create mode 100644 pkgs/by-name/ac/aclpubcheck/test/default.nix
 create mode 100644 pkgs/by-name/ac/aclpubcheck/test/expected-output.txt

diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
new file mode 100644
index 000000000000..48cfd29f5d01
--- /dev/null
+++ b/pkgs/by-name/ac/aclpubcheck/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  callPackage,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "aclpubcheck";
+  version = "0.1-unstable-2026-09-11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "acl-org";
+    repo = "aclpubcheck";
+    rev = "237bee3a554f2d2fcda69cd0cf1edf4168e3d339"; # No Git Tags
+    hash = "sha256-s9kegTZOZEgGx0Yj8jOfzAyjyy1EuabOybMDBoodRvo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    tqdm
+    termcolor
+    pandas
+    pdfplumber
+    rebiber
+    pybtex
+    pylatexenc
+    unidecode
+    tsv
+  ];
+
+  passthru.tests = {
+    example-pdf = callPackage ./test { };
+  };
+
+  meta = {
+    description = "Tool for checking ACL paper submissions";
+    homepage = "https://github.com/acl-org/aclpubcheck";
+    license = with lib.licenses; [ mit ];
+    mainProgram = "aclpubcheck";
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/by-name/ac/aclpubcheck/test/default.nix b/pkgs/by-name/ac/aclpubcheck/test/default.nix
new file mode 100644
index 000000000000..bfda119f09c1
--- /dev/null
+++ b/pkgs/by-name/ac/aclpubcheck/test/default.nix
@@ -0,0 +1,29 @@
+{
+  runCommand,
+  aclpubcheck,
+}:
+runCommand "aclpubcheck-test-example-pdf" { nativeBuildInputs = [ aclpubcheck ]; } ''
+  # aclpubcheck prints out the path that was passed to it, which may change over time if it is a Nix store path.
+  # Since we're comparing the output of aclpubcheck, this would break the test.
+  # To avoid this, pass aclpubcheck a relative path to a symlink in the current working directory instead of the absolute path.
+  # Simply using `cd` to change directories into the example directory does not work,
+  # since aclpubcheck wants to write some files to the current working directory.
+  ln -s '${aclpubcheck.src}/example/2023.acl-tutorials.1.pdf' 2023.acl-tutorials.1.pdf
+
+  aclpubcheck --paper_type long 2023.acl-tutorials.1.pdf > actual-output.txt
+
+  exit_code="$?"
+  if [ "$exit_code" != 0 ]; then
+    echo "Exit code of aclpubcheck was $exit_code while 0 was expected."
+    exit 1
+  fi
+
+  if ! diff '${./expected-output.txt}' actual-output.txt; then
+    echo
+    echo "ERROR: The output was different than expected!"
+    echo "The diff is above."
+    exit 1
+  fi
+
+  touch "$out"
+''
diff --git a/pkgs/by-name/ac/aclpubcheck/test/expected-output.txt b/pkgs/by-name/ac/aclpubcheck/test/expected-output.txt
new file mode 100644
index 000000000000..c580da68bbd8
--- /dev/null
+++ b/pkgs/by-name/ac/aclpubcheck/test/expected-output.txt
@@ -0,0 +1,28 @@
+Checking 2023.acl-tutorials.1.pdf
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Found text violation:	Margin.BOTTOM	{'top': 780, 'bottom': 841}
+Errors. Check errors-2023.acl-tutorials.1.json for details.
+Error (Margin): Text on page 1 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 2 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 3 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 4 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 5 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 6 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 7 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 8 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 9 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+Error (Margin): Text on page 10 bleeds into the bottom margin. It should be empty (e.g., without page number) and populated when building the proceedings.
+
+We detected 10 errors and 0 warnings in your paper.
+In general, it is required that you fix errors for your paper to be published. Fixing warnings is optional, but recommended.
+Important: Some of the margin errors may be spurious. The library detects the location of images, but not whether they have a white background that blends in.
+Important: Some of the warnings generated for citations may be spurious and inaccurate, due to parsing and indexing errors.
+We encourage you to double check the citations and update them depending on the latest source. If you believe that your citation is updated and correct, then please ignore those warnings.
