From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: fix startup issue by disabling GPU acceleration
Date: Sat, 08 Mar 2025 13:19:41 +0000
Message-ID: <387225.c2708280643@nixpkgs.nixlore.dev>
In-Reply-To: <387225@nixpkgs.nixlore.dev>
References: <387225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387225#issuecomment-2708280643
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, turns out the issue was fixed upstream with https://github.com/FlareSolverr/FlareSolverr/commit/8b1851eeb16cd88063394205ba2b893090a69db9.

It's enough to update to the latest commit:

```patch
diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index 85b2d93857c1..8ee30bdfc468 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flaresolverr";
-  version = "3.3.21";
+  version = "3.3.21-unstable-2025-03-04";

   src = fetchFromGitHub {
     owner = "FlareSolverr";
     repo = "FlareSolverr";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-M/snpYKZK3pgzlhYjRYEiAPlK9DUKYRiiu43KcrAy9g=";
+    rev = "ce5369dd413cd71a81ce38a5ccd379f6c9352e23";
+    hash = "sha256-cZ/YT4H2OU5l3AosROnkoyT5qrva5lxKshQMS626f2E=";
   };

   nativeBuildInputs = [ makeWrapper ];
@@ -79,7 +79,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flaresolverr";
     maintainers = with maintainers; [ paveloom ];
     inherit (undetected-chromedriver.meta) platforms;
-    # See https://github.com/NixOS/nixpkgs/issues/332776
-    broken = true;
   };
 })
```
