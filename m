From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Sun, 29 Jun 2025 22:04:46 +0000
Message-ID: <415884.c3017179381@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3017179381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some initial nits:
- Use `tag` over `rev` since we now have tagged releases
- `nativeBuildInputs` should go before `buildInputs`

```diff
diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index c9d0c11bc8b7..dae59029c219 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -64,10 +64,18 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kolunmi";
     repo = "bazaar";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QzzWj6KjyKNMBHQ/RqvUSL6QeokgvK2Fc+23kkt3SMM=";
   };
 
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
   buildInputs = [
     appstream
     flatpak
@@ -88,14 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     libyaml
   ];
 
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
   mesonFlags = [
     (lib.mesonOption "hardcoded_content_config_path" "${finalAttrs.passthru.configFile}")
   ];

```
