From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] cosmic-settings-daemon: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:44 +0000
Message-ID: <599787.patch.ccfca333b17d@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/ccfca333b17d690f6a8832287d77440e6acc6691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112044.N5TzL6DV9ZnogQibQ4kkCqPo2SrBvbMCcSbGFSiqoYM@z>

Diff: https://github.com/pop-os/cosmic-settings-daemon/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit eda40a966517a27f47354a4fb794f5732bd59d6b)
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 2fa142450aa0..1158be21aac2 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -6,6 +6,7 @@
   just,
   makeBinaryWrapper,
   adw-gtk3,
+  aws-lc,
   pkg-config,
   libpulseaudio,
   pipewire,
@@ -21,14 +22,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings-daemon";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-settings-daemon";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-icTGIcs9W7KNJE/2ULikbWM7RsMBN11vIeTJCuqgpmw=";
+    hash = "sha256-IrP6Rrmkw3bO3RoQVoFczjhU4X1r/3O9LuuPCitS3f4=";
   };
 
   postPatch = ''
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/share/themes/adw-gtk3' '${adw-gtk3}/share/themes/adw-gtk3'
   '';
 
-  cargoHash = "sha256-19GGcZmxq/Yp0A6wnR6Y4zKwZ9EiQBj1i5+D9lDAFz8=";
+  cargoHash = "sha256-RGrUAP1f5nOBAa67qZF+OPBFJOCHGJB5dFhNYcE7QFY=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -49,6 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     libinput
     libpulseaudio
     openssl
