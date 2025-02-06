From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coturn: don't install examples due to broken symlinks
Date: Thu, 06 Feb 2025 18:59:32 +0000
Message-ID: <379889.patch.3500c9f71454@nixpkgs.nixlore.dev>
In-Reply-To: <379889@nixpkgs.nixlore.dev>
References: <379889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379889/commits/3500c9f71454e5dfbaa05fd29b334a0175b22c1d
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 pkgs/by-name/co/coturn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index 351796f237c1..d0eca5422fa1 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
     ./dont-call-setgroups-unconditionally.patch
   ];
 
+  configureFlags = [
+    # don't install examples due to broken symlinks
+    "--examplesdir=.."
+  ];
+
   # Workaround build failure on -fno-common toolchains like upstream
   # gcc-10. Otherwise build fails as:
   #   ld: ...-libprom-0.1.1/include/prom_collector_registry.h:37: multiple definition of
