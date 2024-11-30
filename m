From: "Graham Leggett" <minfrin@sharp.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Fetch tarballs from the redwax archive.
Date: Sat, 30 Nov 2024 08:41:32 +0000
Message-ID: <360341.patch.77c969664143@nixpkgs.nixlore.dev>
In-Reply-To: <360341@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341/commits/77c9696641437cc634bf730b7f67744342f9db5f
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redwax-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index 713e90a99098..0f41c8402a61 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -7,9 +7,9 @@ stdenv.mkDerivation rec {
   pname = "redwax-tool";
   version = "0.9.7";
 
-  src = fetchsvn {
-    url = "https://source.redwax.eu/svn/redwax/rt/redwax-tool/tags/redwax-tool-${version}/";
-    sha256 = "sha256-fill-me-in";
+  src = fetchurl {
+    url = "https://archive.redwax.eu/dist/rt/redwax-tool-${version}/redwax-tool-${version}.tar.gz";
+    hash = "sha256-GYxThKyvgeyQ1ksfRrqvDUC+8j/0WgskMgz2/4qN1R4=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config txt2man which ];
