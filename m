From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] webcord{,-vencord}: move to pkgs/by-name, format with nixfmt, fixes for update scripts
Date: Sat, 04 May 2024 20:14:50 +0000
Message-ID: <308993.c2094366806@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993#issuecomment-2094366806
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming the update script works properly

Seems to.

Update log
```
$ nix-shell maintainers/scripts/update.nix --argstr package webcord

Going to be running update for following packages:
 - webcord-4.8.0

Press Enter key to continue...

Running update for:
 - webcord-4.8.0: UPDATING ...
 - webcord-4.8.0: DONE.

Packages updated!

$ git diff
diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index d38fd3570215..f3fb33f5dcc4 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -11,16 +11,16 @@

 buildNpmPackage rec {
   pname = "webcord";
-  version = "4.8.0";
+  version = "4.9.1";

   src = fetchFromGitHub {
     owner = "SpacingBat3";
     repo = "WebCord";
     rev = "refs/tags/v${version}";
-    hash = "sha256-x9Ejb8yxgQhlEfUUfoqbgSffNNtOoFeAyb3OISR+Jz4=";
+    hash = "sha256-sYTMfqZokwJ3CFtArkUckCpQlnyJ1BVpewU92sNaKC8=";
   };

-  npmDepsHash = "sha256-7H4I4vKygMgsPh+OvZZGhpkoQQu1a51yUTwEPJSBM18=";
+  npmDepsHash = "sha256-LxOqpUVl2hXZrfTQfMz1+fVGRuNwG6dX03fGQVYmqq0=";

   nativeBuildInputs = [
     copyDesktopItems
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b9377590668..21785b51cc8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35573,7 +35573,7 @@ with pkgs;

   webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };

-  webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_29; };
+  webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_30; };

   webex = callPackage ../applications/networking/instant-messengers/webex { };
```
