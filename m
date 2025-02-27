From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkpolicy: remove meta.name and add main program
Date: Thu, 27 Feb 2025 21:43:35 +0000
Message-ID: <385646.patch.bdef187f69eb@nixpkgs.nixlore.dev>
In-Reply-To: <385646@nixpkgs.nixlore.dev>
References: <385646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385646/commits/bdef187f69eb213c784b2b72228d64e120a7a56d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkpolicy/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/checkpolicy/package.nix b/pkgs/by-name/ch/checkpolicy/package.nix
index 1703e5db68ce..60b924a9da00 100644
--- a/pkgs/by-name/ch/checkpolicy/package.nix
+++ b/pkgs/by-name/ch/checkpolicy/package.nix
@@ -28,7 +28,13 @@ stdenv.mkDerivation rec {
     "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
   ];
 
-  meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
-    description = "SELinux policy compiler";
-  };
+  meta =
+    removeAttrs libsepol.meta [
+      "outputsToInstall"
+      "name"
+    ]
+    // {
+      description = "SELinux policy compiler";
+      mainProgram = "checkpolicy";
+    };
 }
