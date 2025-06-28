From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nitter: make about page's version string match upstream
Date: Sat, 28 Jun 2025 23:19:15 +0000
Message-ID: <420879.patch.baa70583fa33@nixpkgs.nixlore.dev>
In-Reply-To: <420879@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879/commits/baa70583fa332d86071ad3359ed65a6414813f41
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /about page in upstream uses the format "YYYY.MM.DD-<short commit
hash>"
in the footer. However, the nix package currently uses the nix version
string
for reproducibility. This causes issues with the [nitter instance status
page](https://status.d420.de)
not being able to detect the version of any instance running with nix,
so
this commit tries to make it match what the impure upstream version
would do.

nitter: put date variable in finalAttrs scope

nitter: make about page's version string match upstream

The /about page in upstream uses the format "YYYY.MM.DD-<short commit
hash>"
in the footer. However, the nix package currently uses the nix version
string
for reproducibility. This causes issues with the [nitter instance status
page](https://status.d420.de)
not being able to detect the version of any instance running with nix,
so
this commit tries to make it match what the impure upstream version
would do.

nitter: put date variable in finalAttrs scope
---
 pkgs/by-name/ni/nitter/package.nix | 101 ++++++++++++++---------------
 1 file changed, 48 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index b6cf0909a1d5..ab799efc01bc 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -6,57 +6,52 @@
   replaceVars,
   unstableGitUpdater,
 }:
-
-buildNimPackage (
-  finalAttrs: prevAttrs:
-  let
-    date = "2025-05-01";
-  in
-  {
-    pname = "nitter";
-    version = "0-unstable-${date}";
-
-    src = fetchFromGitHub {
-      owner = "zedeus";
-      repo = "nitter";
-      rev = "e40c61a6ae76431c570951cc4925f38523b00a82";
-      hash = "sha256-YOwoN3sC5g9oV1gbIu2TQE4SCAoNDONvEQy9xvzKD/c=";
-    };
-
-    lockFile = ./lock.json;
-
-    patches = [
-      (replaceVars ./nitter-version.patch {
-        version = lib.replaceString "-" "." date;
-        rev = builtins.substring 0 7 finalAttrs.src.rev;
-        url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] finalAttrs.src.url;
-      })
+buildNimPackage (finalAttrs: prevAttrs: rec {
+  date = "2025-05-01";
+
+  pname = "nitter";
+  version = "0-unstable-${date}";
+
+  src = fetchFromGitHub {
+    owner = "zedeus";
+    repo = "nitter";
+    rev = "e40c61a6ae76431c570951cc4925f38523b00a82";
+    hash = "sha256-YOwoN3sC5g9oV1gbIu2TQE4SCAoNDONvEQy9xvzKD/c=";
+  };
+
+  lockFile = ./lock.json;
+
+  patches = [
+    (replaceVars ./nitter-version.patch {
+      version = lib.replaceString "-" "." date;
+      rev = builtins.substring 0 7 finalAttrs.src.rev;
+      url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] finalAttrs.src.url;
+    })
+  ];
+
+  postBuild = ''
+    nim compile ${toString finalAttrs.nimFlags} -r tools/gencss
+    nim compile ${toString finalAttrs.nimFlags} -r tools/rendermd
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/nitter
+    cp -r public $out/share/nitter/public
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) nitter; };
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/zedeus/nitter";
+    description = "Alternative Twitter front-end";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [
+      erdnaxe
+      infinidoge
     ];
-
-    postBuild = ''
-      nim compile ${toString finalAttrs.nimFlags} -r tools/gencss
-      nim compile ${toString finalAttrs.nimFlags} -r tools/rendermd
-    '';
-
-    postInstall = ''
-      mkdir -p $out/share/nitter
-      cp -r public $out/share/nitter/public
-    '';
-
-    passthru = {
-      tests = { inherit (nixosTests) nitter; };
-      updateScript = unstableGitUpdater { };
-    };
-
-    meta = with lib; {
-      homepage = "https://github.com/zedeus/nitter";
-      description = "Alternative Twitter front-end";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [
-        erdnaxe
-        infinidoge
-      ];
-      mainProgram = "nitter";
-    };
-  }
-)
+    mainProgram = "nitter";
+  };
+})
