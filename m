From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] far2l: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:34 +0000
Message-ID: <579597.patch.3882db23a968@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/3882db23a968139ca1233500fb5bfdb60c75a91c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091934.BNyIMRAwsZbXpv74pqCv7MVWAgFO40_M27mXkXni-FU@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fa/far2l/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 4de2e77c8961..017f795fb0de 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -8,6 +8,7 @@
   ninja,
   pkg-config,
   perl,
+  python3,
   bash,
   xdg-utils,
   zip,
@@ -61,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     perl
     makeWrapper
+    # generates the AppStream metainfo
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.markdown ]))
   ];
 
   buildInputs = [
