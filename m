From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Tue, 10 Jun 2025 04:46:29 +0000
Message-ID: <405747.r2911943730@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#pullrequestreview-2911943730
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Opened an issue with them to see if they'll just revert to using a plain old MIT license.
- Removed whitespace between meta attrs and comment
- Removed `let` binding for simplicity.
- This license was introduced in commit https://github.com/pmp-library/pmp-library/commit/5137606c860362f6d3a4ceb0d801e9316b01be2c which was in 2019 and they have a custom spdxId as well so I added that.

```diff
diff --git a/pkgs/by-name/pm/pmp-library/package.nix b/pkgs/by-name/pm/pmp-library/package.nix
index beb9c14b9fdf..5096a71d6935 100644
--- a/pkgs/by-name/pm/pmp-library/package.nix
+++ b/pkgs/by-name/pm/pmp-library/package.nix
@@ -85,20 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.pmp-library.org";
     changelog = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/CHANGELOG.md";
-
     # Upstream uses a MIT-style license with an explicit employer disclaimer
     # to clarify that the contributor’s employer bears no responsibility.
-    license =
-      let
-        name = "MIT License with employer disclaimer";
-      in
-      {
-        shortName = name;
-        fullName = name;
-        free = true;
-        redistributable = true;
-        url = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/LICENSE.txt";
-      };
+    license = {
+      shortName = "MIT License with employer disclaimer";
+      fullName = "MIT License with employer disclaimer";
+      spdxId = "MIT-with-employer-disclaimer";
+      free = true;
+      redistributable = true;
+      url = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/LICENSE.txt";
+    };
     maintainers = with lib.maintainers; [ yzx9 ];
     platforms = lib.platforms.all;
   };

```

I didn't realize that `lib.mkLicense` isn't exposed in nixpkgs and lives entirely in `lib/licenses.nix` the more you know.
