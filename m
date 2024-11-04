From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazysql: fix version display in `lazysql version` command
Date: Mon, 04 Nov 2024 14:49:54 +0000
Message-ID: <353654.patch.b925be3aec9b@nixpkgs.nixlore.dev>
In-Reply-To: <353654@nixpkgs.nixlore.dev>
References: <353654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353654/commits/b925be3aec9b8bca5cbf6ff0ac5e29a0e0b97ab3
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets `main.version` using `ldflags` to ensure `lazysql version` shows the
correct version instead of "dev".
---
 pkgs/by-name/la/lazysql/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index a5aed8158ae3..f04de04f2d83 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -19,6 +19,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-SKNFViwoMzZ1hKKZSvTm0/kKro1IaUVsC+0Pbv7FoAU=";
 
+  ldflags = [
+   "-X main.version=${version}"
+  ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ xorg.libX11 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
 
   meta = with lib; {
