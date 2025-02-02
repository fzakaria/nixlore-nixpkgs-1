From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optar: fix build
Date: Sun, 02 Feb 2025 21:06:17 +0000
Message-ID: <378933.patch.1c3bfd865d04@nixpkgs.nixlore.dev>
In-Reply-To: <378933@nixpkgs.nixlore.dev>
References: <378933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378933/commits/1c3bfd865d0423d20ac5583d950f72beb3b19854
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
index 0e43288016fd..6f32f0fb7c62 100644
--- a/pkgs/by-name/op/optar/package.nix
+++ b/pkgs/by-name/op/optar/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
       --replace 'convert ' "${lib.getBin imagemagick}/bin/convert "
   '';
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=implicit-int" ];
+
   preInstall = ''
     mkdir -p $out/bin
   '';
