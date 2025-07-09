From: "Nathan Warner" <nathan@frcv.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rename the binary to match upstream name
Date: Wed, 09 Jul 2025 14:22:47 +0000
Message-ID: <423796.patch.8a8ec917b478@nixpkgs.nixlore.dev>
In-Reply-To: <423796@nixpkgs.nixlore.dev>
References: <423796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423796/commits/8a8ec917b47852eb0f0fd658544aa17104293603
X-GitHub-Login: itsamenathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librespeed-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librespeed-cli/package.nix b/pkgs/by-name/li/librespeed-cli/package.nix
index b2a64f0fdbcb..da6eac10f641 100644
--- a/pkgs/by-name/li/librespeed-cli/package.nix
+++ b/pkgs/by-name/li/librespeed-cli/package.nix
@@ -21,13 +21,17 @@ buildGoModule rec {
   # Tests have additional requirements
   doCheck = false;
 
+  postInstall = ''
+    mv $out/bin/speedtest-cli $out/bin/librespeed-cli
+  '';
+
   meta = with lib; {
     description = "Command line client for LibreSpeed";
     homepage = "https://github.com/librespeed/speedtest-cli";
     changelog = "https://github.com/librespeed/speedtest-cli/releases/tag/${src.tag}";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ fab ];
-    mainProgram = "speedtest-cli";
+    mainProgram = "librespeed-cli";
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
