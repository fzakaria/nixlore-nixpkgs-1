From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nbd: drop ad-hoc copying of readme, the manpages already cover everything
Date: Sat, 02 Dec 2023 17:23:53 +0000
Message-ID: <271718.patch.d12f11bbb1b9@nixpkgs.nixlore.dev>
In-Reply-To: <271718@nixpkgs.nixlore.dev>
References: <271718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271718/commits/d12f11bbb1b9b49b5deb8447062ce03eb36ccbfa
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nbd/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/networking/nbd/default.nix b/pkgs/tools/networking/nbd/default.nix
index d18ee47dff65..c7cb5632dfe4 100644
--- a/pkgs/tools/networking/nbd/default.nix
+++ b/pkgs/tools/networking/nbd/default.nix
@@ -38,11 +38,6 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
   ];
 
-  postInstall = ''
-    mkdir -p "$out/share/doc/nbd-${version}"
-    cp README.md "$out/share/doc/nbd-${version}/"
-  '';
-
   doCheck = !stdenv.isDarwin;
 
   passthru.tests = {
