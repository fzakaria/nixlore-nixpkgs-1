From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bzip3: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:42 +0000
Message-ID: <600997.patch.f34bcae572a1@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/f34bcae572a17a90338f3c48d2b59b323fe420d0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzip3/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bz/bzip3/package.nix b/pkgs/by-name/bz/bzip3/package.nix
index e2b626cace43..897d0fff4693 100644
--- a/pkgs/by-name/bz/bzip3/package.nix
+++ b/pkgs/by-name/bz/bzip3/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   autoreconfHook,
   pkg-config,
   testers,
@@ -32,11 +33,18 @@ stdenv.mkDerivation (finalAttrs: {
     rm .gitignore
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of bz3cat, bz3grep and the other scripts
+  ];
+
   configureFlags = [
     "--disable-arch-native"
   ]
