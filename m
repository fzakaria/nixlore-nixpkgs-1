From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/cups-pdf: migration to `runTest`
Date: Wed, 05 Mar 2025 19:18:36 +0000
Message-ID: <387364.patch.f4f89032a17f@nixpkgs.nixlore.dev>
In-Reply-To: <387364@nixpkgs.nixlore.dev>
References: <387364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387364/commits/f4f89032a17fdf3d327f9362fcbb4c7cdfe8d1ba
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/cups-pdf.nix  | 82 +++++++++++++++++++--------------------
 2 files changed, 41 insertions(+), 43 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fc31d6f5909..1cbdbaa8447b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -343,7 +343,7 @@ in
   crabfit = handleTest ./crabfit.nix { };
   cri-o = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./cri-o.nix { };
   cryptpad = runTest ./cryptpad.nix;
-  cups-pdf = handleTest ./cups-pdf.nix { };
+  cups-pdf = runTest ./cups-pdf.nix;
   curl-impersonate = handleTest ./curl-impersonate.nix { };
   custom-ca = handleTest ./custom-ca.nix { };
   croc = handleTest ./croc.nix { };
diff --git a/nixos/tests/cups-pdf.nix b/nixos/tests/cups-pdf.nix
index 917c3d8d4a8c..69f455a67c94 100644
--- a/nixos/tests/cups-pdf.nix
+++ b/nixos/tests/cups-pdf.nix
@@ -1,47 +1,45 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "cups-pdf";
+{ hostPkgs, lib, ... }:
+{
+  name = "cups-pdf";
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        imports = [ ./common/user-account.nix ];
-        environment.systemPackages = [ pkgs.poppler-utils ];
-        fonts.packages = [ pkgs.dejavu_fonts ]; # yields more OCR-able pdf
-        services.printing.cups-pdf.enable = true;
-        services.printing.cups-pdf.instances = {
-          opt = { };
-          noopt.installPrinter = false;
-        };
-        hardware.printers.ensurePrinters = [
-          {
-            name = "noopt";
-            model = "CUPS-PDF_noopt.ppd";
-            deviceUri = "cups-pdf:/noopt";
-          }
-        ];
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+      environment.systemPackages = [ pkgs.poppler-utils ];
+      fonts.packages = [ pkgs.dejavu_fonts ]; # yields more OCR-able pdf
+      services.printing.cups-pdf.enable = true;
+      services.printing.cups-pdf.instances = {
+        opt = { };
+        noopt.installPrinter = false;
       };
+      hardware.printers.ensurePrinters = [
+        {
+          name = "noopt";
+          model = "CUPS-PDF_noopt.ppd";
+          deviceUri = "cups-pdf:/noopt";
+        }
+      ];
+    };
 
-    # we cannot check the files with pdftotext, due to
-    # https://github.com/alexivkin/CUPS-PDF-to-PDF/issues/7
-    # we need `imagemagickBig` as it has ghostscript support
+  # we cannot check the files with pdftotext, due to
+  # https://github.com/alexivkin/CUPS-PDF-to-PDF/issues/7
+  # we need `imagemagickBig` as it has ghostscript support
 
-    testScript = ''
-      from subprocess import run
-      machine.wait_for_unit("multi-user.target")
-      for name in ("opt", "noopt"):
-          text = f"test text {name}".upper()
-          machine.wait_until_succeeds(f"lpstat -v {name}")
-          machine.succeed(f"su - alice -c 'echo -e \"\n  {text}\" | lp -d {name}'")
-          # wait until the pdf files are completely produced and readable by alice
-          machine.wait_until_succeeds(f"su - alice -c 'pdfinfo /var/spool/cups-pdf-{name}/users/alice/*.pdf'")
-          machine.succeed(f"cp /var/spool/cups-pdf-{name}/users/alice/*.pdf /tmp/{name}.pdf")
-          machine.copy_from_vm(f"/tmp/{name}.pdf", "")
-          run(f"${pkgs.imagemagickBig}/bin/convert -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)
-          assert text.encode() in run(f"${lib.getExe pkgs.tesseract} $out/{name}.jpeg stdout", shell=True, check=True, capture_output=True).stdout
-    '';
+  testScript = ''
+    from subprocess import run
+    machine.wait_for_unit("multi-user.target")
+    for name in ("opt", "noopt"):
+        text = f"test text {name}".upper()
+        machine.wait_until_succeeds(f"lpstat -v {name}")
+        machine.succeed(f"su - alice -c 'echo -e \"\n  {text}\" | lp -d {name}'")
+        # wait until the pdf files are completely produced and readable by alice
+        machine.wait_until_succeeds(f"su - alice -c 'pdfinfo /var/spool/cups-pdf-{name}/users/alice/*.pdf'")
+        machine.succeed(f"cp /var/spool/cups-pdf-{name}/users/alice/*.pdf /tmp/{name}.pdf")
+        machine.copy_from_vm(f"/tmp/{name}.pdf", "")
+        run(f"${hostPkgs.imagemagickBig}/bin/convert -density 300 $out/{name}.pdf $out/{name}.jpeg", shell=True, check=True)
+        assert text.encode() in run(f"${lib.getExe hostPkgs.tesseract} $out/{name}.jpeg stdout", shell=True, check=True, capture_output=True).stdout
+  '';
 
-    meta.maintainers = [ lib.maintainers.yarny ];
-  }
-)
+  meta.maintainers = [ lib.maintainers.yarny ];
+}
