From: "Gregor Pogacnik" <grega@pogacnik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkpasswd: fix darwin build
Date: Fri, 23 Aug 2024 15:27:37 +0000
Message-ID: <336803.patch.d783feb8ee1e@nixpkgs.nixlore.dev>
In-Reply-To: <336803@nixpkgs.nixlore.dev>
References: <336803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336803/commits/d783feb8ee1e2a3cb7e50da6ea6db381da912dc7
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mkpasswd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
index edbdfdc711c6..88511425a9d1 100644
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ b/pkgs/tools/security/mkpasswd/default.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation {
   pname = "mkpasswd";
   inherit (whois) version src patches;
 
+  CFLAGS = lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";
+
   nativeBuildInputs = [ perl pkg-config ];
   buildInputs = [ libxcrypt ];
 
