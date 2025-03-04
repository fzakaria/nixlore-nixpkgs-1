From: "Graham Leggett" <minfrin@sharp.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add flags to ./configure.
Date: Tue, 04 Mar 2025 12:20:53 +0000
Message-ID: <386995.patch.77f063379068@nixpkgs.nixlore.dev>
In-Reply-To: <386995@nixpkgs.nixlore.dev>
References: <386995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386995/commits/77f063379068a2a19b8d519d9b85f09f5d47f0d3
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redwax-tool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index b0b41ad9a8f7..cdce129f20ed 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkg-config txt2man which ];
   buildInputs = [ openssl nss p11-kit libical ldns unbound apr aprutil ];
+  configureFlags = [ "--with-openssl" "--with-nss" "--with-p11-kit" "--with-libical" "--with-ldns" "--with-unbound" "--with-bash-completion-dir=yes" ];
 
   meta = with lib; {
     homepage = "https://redwax.eu/rt/";
