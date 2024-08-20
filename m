From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] littlefs-fuse: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:42:54 +0000
Message-ID: <336172.patch.b612df820c60@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/b612df820c6078d49bff689a0387b4e078618a5c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlefs-fuse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/littlefs-fuse/package.nix b/pkgs/by-name/li/littlefs-fuse/package.nix
index c026a8b7ce07..a4150b8786b5 100644
--- a/pkgs/by-name/li/littlefs-fuse/package.nix
+++ b/pkgs/by-name/li/littlefs-fuse/package.nix
@@ -5,15 +5,15 @@ stdenv.mkDerivation rec {
   version = "2.7.8";
   src = fetchFromGitHub {
     owner = "littlefs-project";
-    repo = pname;
+    repo = "littlefs-fuse";
     rev = "v${version}";
     hash = "sha256-dJt2Tcw+qdcOoZ9ejao9NXys/OYQTvbP9+dD6DCzFAw=";
   };
   buildInputs = [ fuse ];
   installPhase = ''
     runHook preInstall
-    install -D lfs $out/bin/${pname}
-    ln -s $out/bin/${pname} $out/bin/mount.littlefs
+    install -D lfs $out/bin/littlefs-fuse
+    ln -s $out/bin/littlefs-fuse $out/bin/mount.littlefs
     ln -s $out/bin $out/sbin
     runHook postInstall
   '';
