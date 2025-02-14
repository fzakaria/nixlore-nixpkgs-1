From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "devenv: disable telemetry by default"
Date: Fri, 14 Feb 2025 08:36:29 +0000
Message-ID: <381981.patch.caade90015f0@nixpkgs.nixlore.dev>
In-Reply-To: <381981@nixpkgs.nixlore.dev>
References: <381981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381981/commits/caade90015f0b8ddabe2eb9cfcd75077875c5074
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1aca3c42132e5231776c7199a78d6aec184be729.

Since I'm the maintainer and author of this package, I was never asked
if I agree with this change and I don't.

It's going to make it really hard to improve the generation without
telemetry, otherwise we wouldn't have done it.
---
 pkgs/by-name/de/devenv/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 0153deb0433c..6e64ccf592e2 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -74,7 +74,6 @@ rustPlatform.buildRustPackage {
       wrapProgram $out/bin/devenv \
         --prefix PATH ":" "$out/bin:${cachix}/bin" \
         --set DEVENV_NIX ${devenv_nix} \
-        --set-default DO_NOT_TRACK 1 \
         ${setDefaultLocaleArchive}
 
       # Generate manpages
