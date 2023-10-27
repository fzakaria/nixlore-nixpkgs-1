From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] unbound: fix for structuredAttrs
Date: Fri, 27 Oct 2023 11:34:05 +0000
Message-ID: <263773.patch.c2414bba556d@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/c2414bba556d0b609319ad1fe7b5dc3dbbeeccd5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index a1a908340003..302f8cca0b33 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -145,7 +145,11 @@ stdenv.mkDerivation rec {
     # Build libunbound again, but only against nettle instead of openssl.
     # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
     ''
-      configureFlags="$configureFlags --with-nettle=${nettle.dev} --with-libunbound-only"
+      if [ -n "$__structuredAttrs" ]; then
+        configureFlags=("''${configureFlags[@]}" "--with-nettle=${nettle.dev}" "--with-libunbound-only")
+      else
+        configureFlags="$configureFlags --with-nettle=${nettle.dev} --with-libunbound-only"
+      fi
       configurePhase
       buildPhase
       if [ -n "$doCheck" ]; then
