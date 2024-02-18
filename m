From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Sun, 18 Feb 2024 13:41:54 +0000
Message-ID: <289748.rc1493769529@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1493767352@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1493767352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1493769529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -101,7 +102,8 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs --build \
>        tests/integration-test.py \
> -      tests/unittest_inspector.py
> +      tests/unittest_inspector.py \
> +      src/powerprofilesctl

Maybe something like

```patch
diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
index 51b1b80001b2..9e94024bf829 100644
--- a/pkgs/os-specific/linux/power-profiles-daemon/default.nix
+++ b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
     libxslt # for xsltproc for building docs
     gobject-introspection
     wrapGAppsNoGuiHook
-    python3.pkgs.wrapPython
     # checkInput but cheked for during the configuring
     (python3.pythonOnBuildForHost.withPackages (ps: with ps; [
       pygobject3
@@ -67,16 +66,14 @@ stdenv.mkDerivation rec {
     upower
     glib
     polkit
-    python3 # for cli tool
+    # for cli tool
+    (python3.withPackages (ps: [
+      ps.pygobject3
+    ]))
   ];
 
   strictDeps = true;
 
-  # for cli tool
-  pythonPath = [
-    python3.pkgs.pygobject3
-  ];
-
   checkInputs = [
     umockdev
   ];
@@ -102,7 +99,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs --build \
       tests/integration-test.py \
-      tests/unittest_inspector.py \
+      tests/unittest_inspector.py
+
+    patchShebangs --host \
       src/powerprofilesctl
   '';
 
```
