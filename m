From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apfsprogs: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 15:29:35 +0000
Message-ID: <337271.patch.85852fa6617a@nixpkgs.nixlore.dev>
In-Reply-To: <337271@nixpkgs.nixlore.dev>
References: <337271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337271/commits/85852fa6617abe4d107cbcef72183f032cf3c35d
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfsprogs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apfsprogs/package.nix b/pkgs/by-name/ap/apfsprogs/package.nix
index 526cff28dbca..5498d05422ce 100644
--- a/pkgs/by-name/ap/apfsprogs/package.nix
+++ b/pkgs/by-name/ap/apfsprogs/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   in ''
     substituteInPlace \
       apfs-snap/Makefile apfsck/Makefile mkapfs/Makefile \
-      --replace \
+      --replace-fail \
         '$(shell git describe --always HEAD | tail -c 9)' \
         '${shortRev}'
   '';
