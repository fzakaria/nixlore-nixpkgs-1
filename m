From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sun, 02 Feb 2025 22:18:17 +0000
Message-ID: <378350.c2629582741@nixpkgs.nixlore.dev>
In-Reply-To: <378350@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#issuecomment-2629582741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved `itstool`  and  `yelp-tools` outside of gnome optional since they are referenced and used in the root `CMakeLists.txt` of the project regardless of qt or gnome. 
```diff
modified   pkgs/by-name/pa/parabolic/package.nix
@@ -46,10 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
       gettext
       ninja
       pkg-config
-    ]
-    ++ lib.optionals (uiPlatform == "gnome") [
       itstool
       yelp-tools
+    ]
+    ++ lib.optionals (uiPlatform == "gnome") [
       wrapGAppsHook4
       blueprint-compiler
       glib
```
