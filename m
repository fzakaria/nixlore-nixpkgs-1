From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] nohydra: fix the sagetex problem
Date: Thu, 23 Nov 2023 09:36:14 +0000
Message-ID: <269403.patch.a1c3535eca86@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/a1c3535eca8681b9adb62cdfe2171e8f950a57b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nohydra/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/nohydra/default.nix b/pkgs/top-level/nohydra/default.nix
index 40d06dd74dd4..012d706e0556 100644
--- a/pkgs/top-level/nohydra/default.nix
+++ b/pkgs/top-level/nohydra/default.nix
@@ -231,9 +231,17 @@ let
       let
         drvFile-discarded = builtins.unsafeDiscardStringContext drvFile;
         imported = import drvFile;
-        outputs = map
-          (output: builtins.unsafeDiscardStringContext (output.outputName or "out"))
-          imported.all;
+
+        # some derivations, notably pkgs.sagetex, lack an "out"
+        # output.  So we must calculate the name of a valid output;
+        # if we fail to do so, we get errors like:
+        #
+        # error: derivation '/nix/store/k2ihki1cbdz7fma845xpdadnkd3s36zf-sagetex-3.6.1.drv' lacks an 'outputName' attribute
+        # error: derivation '/nix/store/9v3nww63p1cagai3nj1cggpc8g9v0jic-sagetex-3.6.1.drv' does not have wanted outputs 'out'
+        #
+        outputName =
+          builtins.unsafeDiscardStringContext
+            ((builtins.elemAt imported.all 0).outputName or "out");
       in {
         name = "";
         type = "derivation";
@@ -242,6 +250,7 @@ let
             inherit outputs;
           };
         };
+        inherit outputName;
       })
       unrealised-drvpaths;
 
