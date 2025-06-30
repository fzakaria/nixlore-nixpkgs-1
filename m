From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pcre2: Disable JIT SEAlloc on ELFv1 ppc64
Date: Mon, 30 Jun 2025 15:48:06 +0000
Message-ID: <421280.patch.7a683001cfe2@nixpkgs.nixlore.dev>
In-Reply-To: <421280@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280/commits/7a683001cfe2a1e679e6a0ccabbf391f10d59543
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes consistent segfaults when trying to use Perl regex in gnugrep.
---
 pkgs/development/libraries/pcre2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 3667510d9a10..93acf5481967 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -3,7 +3,9 @@
   stdenv,
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
-  withJitSealloc ? true,
+  # Causes consistent segfaults on ELFv1 PPC64 when trying to use Perl regex in gnugrep
+  # https://github.com/PCRE2Project/pcre2/issues/762
+  withJitSealloc ? !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv1),
 }:
 
 stdenv.mkDerivation rec {
