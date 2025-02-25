From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 4.0.1 -> 5.0.5
Date: Tue, 25 Feb 2025 20:22:50 +0000
Message-ID: <384988.c2683200374@nixpkgs.nixlore.dev>
In-Reply-To: <384988@nixpkgs.nixlore.dev>
References: <384988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384988#issuecomment-2683200374
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on Darwin, with the following additional change:

```
diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 4787f82ed1d6..af12450f6da1 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -9,6 +9,7 @@
   gobject-introspection,
   wrapGAppsHook4,
   desktop-file-utils,
+  fetchpatch2,
   libadwaita,
   gtksourceview5,
   xdg-utils,
@@ -20,16 +21,23 @@

 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "4.0.1";
+  version = "5.0.1";
   pyproject = false; # Built with meson

   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-BTTqSYoyhtFh+sk95hTNpg9AK/mdnXKz3hy/nqSbSTQ=";
+    hash = "sha256-Vy5eep9/2X03ttpo85TZ2mFBbuIu2ukxNc//0oVxhOo=";
   };

+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/Jeffser/Alpaca/commit/ad1cb9fc02fe9709ee1a9938db1cd841f3e5e075.patch?full_index=1";
+      hash = "sha256-okUxzduW/kvBvYhVmW2dlbrefLkRmuK7hthBPjjC634=";
+    })
+  ];
+
   nativeBuildInputs = [
     appstream
     meson
@@ -58,6 +66,7 @@ python3Packages.buildPythonApplication rec {
     odfpy
     pyicu
     matplotlib
+    openai
   ];

   dontWrapGApps = true;
@@ -95,6 +104,6 @@ python3Packages.buildPythonApplication rec {
       aleksana
       Gliczy
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
```

and it kinda works. Feel free to pick this change up; otherwise I will post a PR after this one is merged.
