From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Sat, 24 Aug 2024 10:18:20 +0000
Message-ID: <335550.c2308314848@nixpkgs.nixlore.dev>
In-Reply-To: <335550@nixpkgs.nixlore.dev>
References: <335550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335550#issuecomment-2308314848
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I do it myself? Download and edit the nixpkg default.nix and edit it?

Sorry, I didn't mean "you" as in you specifically, but more generally as a third person pronoun. I don't know how either, never contributed to nixpkgs before 😅. I meant for the question to be at nixpkgs contributors to know if what I proposed makes sense.

EDIT: Oh, might have misunderstood you. If you want to do the same thing I did then yes, get a local clone of nixpkgs, edit the default.nix file and point your system nixpkgs to the local clone.
Here's the patch that worked for me:

Click to show patch
```patch
From cd0c64d76ffd4d113080421c8fa0ad27fc843ea4 Mon Sep 17 00:00:00 2001
From: TheColorman <github@colorman.me>
Date: Sat, 24 Aug 2024 13:01:47 +1000
Subject: [PATCH] Fix vmware gdbm dependency

---
 .../vmware-workstation/default.nix               | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
index 83d2361a9990..e4d5673305f0 100644
--- a/pkgs/applications/virtualization/vmware-workstation/default.nix
+++ b/pkgs/applications/virtualization/vmware-workstation/default.nix
@@ -79,20 +79,6 @@ let
     sha256 = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";
   };

-  gdbm3 = gdbm.overrideAttrs (old: rec {
-    version = "1.8.3";
-
-    src = fetchurl {
-      url = "mirror://gnu/gdbm/gdbm-${version}.tar.gz";
-      sha256 = "sha256-zDQDOKLii0AFirnrU1SiHVP4ihWC6iG6C7GFw3ooHck=";
-    };
-
-    installPhase = ''
-      mkdir -p $out/lib
-      cp .libs/libgdbm*.so* $out/lib/
-    '';
-  });
-
   vmware-unpack-env = buildFHSEnv rec {
     name = "vmware-unpack-env";
     targetPkgs = pkgs: [ zlib ];
@@ -114,7 +100,7 @@ stdenv.mkDerivation rec {
     libxslt
     libxml2
     libuuid
-    gdbm3
+    gdbm
     readline
     xz
     cups
--
2.45.2

```
Note that it doesn't pin the version of gdbm, it will always use the latest version from nixpkgs which may cause with future versions. I'm assuming there was a reason the original was pinned to 1.8.3.
