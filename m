From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strace-with-colors: init at 6.3-1
Date: Sun, 19 May 2024 00:04:12 +0000
Message-ID: <312762.patch.b2b5376a8930@nixpkgs.nixlore.dev>
In-Reply-To: <312762@nixpkgs.nixlore.dev>
References: <312762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312762/commits/b2b5376a8930f8166a62b4b256e4c17f0cdb5117
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cefca0ede904..905bf2aa7315 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19597,6 +19597,17 @@ with pkgs;
 
   strace = callPackage ../development/tools/misc/strace { };
 
+  # Strace patched to have colored output.
+  strace-with-colors = strace.overrideAttrs (prev: {
+    patches = prev.patches or [ ] ++ lib.singleton (fetchpatch {
+      url = "https://raw.githubusercontent.com/xfgusta/strace-with-colors/v6.3-1/strace-with-colors.patch";
+      hash = "sha256-gcQldGsRgvGnrDX0zqcLTpEpchNEbCUFdKyii0wetEI=";
+    });
+    meta = prev.meta // {
+      description = prev.meta.description + " (with xfgusta's colors patch)";
+    };
+  });
+
   strace-analyzer = callPackage ../development/tools/misc/strace-analyzer { };
 
   stylelint = callPackage ../development/tools/analysis/stylelint { };
