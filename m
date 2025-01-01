From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-review: suffix PATH rather than prefix
Date: Wed, 01 Jan 2025 19:26:27 +0000
Message-ID: <370022.patch.60fb88991e26@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022/commits/60fb88991e261919c1269a7eb794aad461306abe
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prefers using the required binaries from the user's env if present which
should be preferred unless there are specific requirements on the binaries given
at build time.

This allows using e.g. Lix without needing to overlay the nix package.
---
 pkgs/by-name/ni/nixpkgs-review/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index 88e11eccb51e..33356d0233b5 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication rec {
         ++ lib.optional withNom nix-output-monitor;
     in
     [
-      "--prefix PATH : ${lib.makeBinPath binPath}"
+      "--suffix PATH : ${lib.makeBinPath binPath}"
       "--set-default NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
       # we don't have any runtime deps but nixpkgs-review shells might inject unwanted dependencies
       "--unset PYTHONPATH"
