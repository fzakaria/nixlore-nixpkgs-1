From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musikcube: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 10:58:27 +0000
Message-ID: <601243.patch.a6cc5300ed9a@nixpkgs.nixlore.dev>
In-Reply-To: <601243@nixpkgs.nixlore.dev>
References: <601243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601243/commits/a6cc5300ed9a6eb4f16b1f4e7dff5c213f2e5198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musikcube/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index 1b2435d2eace..76564e2a7ba3 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -1,5 +1,6 @@
 {
   asio,
+  bashNonInteractive,
   cmake,
   curl,
   fetchFromGitHub,
@@ -47,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -73,7 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
     pulseaudio
   ]
   ++ lib.optionals sndioSupport [ sndio ]
-  ++ lib.optionals pipewireSupport [ pipewire ];
+  ++ lib.optionals pipewireSupport [ pipewire ]
+  # Shebangs of the musikcube and musikcubed launchers
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   cmakeFlags = [ "-DDISABLE_STRIP=true" ];
 
