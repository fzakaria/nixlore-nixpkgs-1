From: "CMGeldenhuys" <CMGeldenhuys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Tue, 23 Jun 2026 14:30:52 +0000
Message-ID: <384042.c4780295555@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-4780295555
X-GitHub-Login: CMGeldenhuys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Cause:** textext's `find_gtk3` doesn't import GTK in-process instead it probes via a subprocess:

    call_command([sys.executable, "-c", "import gi; gi.require_version('Gtk','3.0'); ..."])

The nixpkgs python wrapper (`wrap-python.nix`) makes runtime deps importable to the wrapped process *in-process only*, by injecting a `site.addsitedir(...)` preamble into the script, as it intentionally does **not** export `PYTHONPATH`. So in-process `import gi` works, but the freshly spawned probe subprocess starts a bare interpreter with no `PYTHONPATH`, and thus can't find `gi`, and the check fails. Since `_tkinter` isn't available either, textext reports "Neither GTK nor TkInter has been found" and won't launch. (The real GUI imports `gi` in-process, so only the gatekeeping probe is broken.)

I can't seem to find if this isn't a regression in the wrapper or in textext, or in deps packaging. I have not bisected any commits.

**Quick fix:**  export `PYTHONPATH` on the wrapper so the probe subprocess inherits the deps. `preFixup` already assembles `makeWrapperArgs`:

```diff
--- a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
@@ -106,7 +106,23 @@
     # Prepare for wrapping
     chmod +x "$out/share/inkscape/extensions/textext/__main__.py"
     sed -i '1i#!/usr/bin/env python3' "$out/share/inkscape/extensions/textext/__main__.py"
 
     # Include gobject-introspection typelibs in the wrapper.
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+
+    # TexText probes for GTK by spawning `sys.executable -c "import gi; ..."`.
+    # The python wrapper makes deps importable in-process (site.addsitedir) and
+    # does not export PYTHONPATH, so that subprocess starts a bare interpreter,
+    # fails to import gi, and TexText reports "Neither GTK nor TkInter has been
+    # found". Export PYTHONPATH so the probe subprocess inherits the deps.
+    makeWrapperArgs+=(--prefix PYTHONPATH : "${
+      lib.makeSearchPath python3.sitePackages [
+        python3.pkgs.pygobject3
+        python3.pkgs.pycairo
+        python3.pkgs.lxml
+        python3.pkgs.cssselect
+        python3.pkgs.numpy
+        python3.pkgs.tinycss2
+      ]
+    }")
   '';
```
Happy to draft a PR if @raboof is happy with the fix.

Confirmed working on 25.11, with an overlay. Something like this should work:
```nix
inkscape-with-extensions.override {
    inkscapeExtensions = [
      (inkscape-extensions.textext.overridePythonAttrs (old: {
        preFixup = (old.preFixup or "") + ''
          makeWrapperArgs+=(--prefix PYTHONPATH : "${
            lib.makeSearchPath python3.sitePackages (with python3.pkgs; [
              pygobject3 pycairo lxml cssselect numpy tinycss2
            ])}")
        '';
      }))
    ];
  }
```

Cleaner but more invasive alternative would be to patch textext's `find_gtk3`/`find_tkinter` to import in-process rather than via a subprocess. That would  avoid exporting `PYTHONPATH` at all, which otherwise leaks into subprocesses textext spawns, e.g. the `inkscape` it calls for SVG conversion.
