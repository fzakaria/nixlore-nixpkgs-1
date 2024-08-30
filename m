From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nekoray: refactor source fetching and geodata copying
Date: Fri, 30 Aug 2024 11:53:06 +0000
Message-ID: <338390.patch.f7a0d6e2195f@nixpkgs.nixlore.dev>
In-Reply-To: <338390@nixpkgs.nixlore.dev>
References: <338390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338390/commits/f7a0d6e2195f3a5d60a972ce23c3e2094d2fe7fb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekoray/nekobox-core.nix |   9 +-
 pkgs/by-name/ne/nekoray/nekoray-core.nix |   9 +-
 pkgs/by-name/ne/nekoray/package.nix      | 113 ++++++++---------------
 3 files changed, 41 insertions(+), 90 deletions(-)

diff --git a/pkgs/by-name/ne/nekoray/nekobox-core.nix b/pkgs/by-name/ne/nekoray/nekobox-core.nix
index 43663ac9797e..f06023e843b9 100644
--- a/pkgs/by-name/ne/nekoray/nekobox-core.nix
+++ b/pkgs/by-name/ne/nekoray/nekobox-core.nix
@@ -2,20 +2,13 @@
   buildGoModule,
   version,
   src,
-  extraSources,
 }:
 
 buildGoModule rec {
   pname = "nekobox-core";
   inherit version src;
-  sourceRoot = "${src.name}/go/cmd/nekobox_core";
 
-  postPatch = ''
-    cp -r --no-preserve=all ${extraSources.libneko} ../../../../libneko
-    cp -r --no-preserve=all ${extraSources.sing-box-extra} ../../../../sing-box-extra
-    cp -r --no-preserve=all ${extraSources.sing-box} ../../../../sing-box
-    cp -r --no-preserve=all ${extraSources.sing-quic} ../../../../sing-quic
-  '';
+  sourceRoot = "${src.name}/nekoray/go/cmd/nekobox_core";
 
   vendorHash = "sha256-q/Co67AwJVElJnEY2O0SLLUzwlGiqazKu+fD/nnbrTk=";
 
diff --git a/pkgs/by-name/ne/nekoray/nekoray-core.nix b/pkgs/by-name/ne/nekoray/nekoray-core.nix
index 0488bc713e57..f2e965459494 100644
--- a/pkgs/by-name/ne/nekoray/nekoray-core.nix
+++ b/pkgs/by-name/ne/nekoray/nekoray-core.nix
@@ -2,18 +2,13 @@
   buildGoModule,
   version,
   src,
-  extraSources,
 }:
 
 buildGoModule rec {
   pname = "nekoray-core";
   inherit version src;
-  sourceRoot = "${src.name}/go/cmd/nekoray_core";
 
-  postPatch = ''
-    cp -r --no-preserve=all ${extraSources.libneko} ../../../../libneko
-    cp -r --no-preserve=all ${extraSources.Xray-core} ../../../../Xray-core
-  '';
+  sourceRoot = "${src.name}/nekoray/go/cmd/nekoray_core";
 
   vendorHash = "sha256-gxp5oI7qO+bdSe8Yrb9I4Wkl5TqqZeIhzcQDg1OpRkc=";
 
@@ -21,6 +16,6 @@ buildGoModule rec {
     "-w"
     "-s"
     "-X github.com/matsuridayo/libneko/neko_common.Version_neko=${version}"
-    "-X github.com/matsuridayo/libneko/neko_common.Version_v2ray=${extraSources.Xray-core.rev}"
+    "-X github.com/matsuridayo/libneko/neko_common.Version_v2ray=???"
   ];
 }
diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 5b648feddb1c..273f1812abea 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -18,72 +18,40 @@
   sing-geosite,
 }:
 
-let
-  fetchSource =
-    args:
-    fetchFromGitHub (
-      args
-      // {
-        owner = "MatsuriDayo";
-        repo = args.name;
-      }
-    );
-
-  extraSources = {
-    # revs found in https://github.com/MatsuriDayo/nekoray/blob/<version>/libs/get_source_env.sh
-    Xray-core = fetchSource {
-      name = "Xray-core";
-      rev = "01208225ee7e508044cca8eb6776a117bcecd997";
-      hash = "sha256-R66i9MITdE9JlhD4wV0EitKPxyahQqDNpunUxVTmupA=";
-    };
-    sing-box-extra = fetchSource {
-      name = "sing-box-extra";
-      rev = "d31d6da26a51a929349e0d75fd89dccbe20d1268";
-      hash = "sha256-YlzMAff8VOZGyCP7ksjcmoBDHT5llTYwwXIrs+qO5P4=";
-    };
-
-    # revs found in https://github.com/MatsuriDayo/sing-box-extra/blob/<sing-box-extra.rev>/libs/get_source_env.sh
-    sing-box = fetchSource {
-      name = "sing-box";
-      rev = "64f4eed2c667d9ff1e52a84233dee0e2ca32c17e";
-      hash = "sha256-jIg/+fvTn46h6tE6YXtov+ZaBD/ywApTZbzHlT5v4lM=";
-    };
-    sing-quic = fetchSource {
-      name = "sing-quic";
-      rev = "e396733db4de15266f0cfdb43c392aca0759324a";
-      hash = "sha256-un5NtZPRx1QAjwNhXkR9OVGldtfM1jQoNRUzt9oilUE=";
-    };
-    libneko = fetchSource {
-      name = "libneko";
-      rev = "5277a5bfc889ee7a89462695b0e678c1bd4909b1";
-      hash = "sha256-6dlWDzI9ox4PQzEtJNgwA0pXmPC7fGrGId88Zl+1gpw=";
-    };
-  };
-
-  geodata = {
-    "geoip.dat" = "${v2ray-geoip}/share/v2ray/geoip.dat";
-    "geosite.dat" = "${v2ray-domain-list-community}/share/v2ray/geosite.dat";
-    "geoip.db" = "${sing-geoip}/share/sing-box/geoip.db";
-    "geosite.db" = "${sing-geosite}/share/sing-box/geosite.db";
-  };
-
-  installGeodata = lib.concatStringsSep "\n" (
-    lib.mapAttrsToList (filename: file: ''
-      install -Dm644 ${file} "$out/share/nekoray/${filename}"
-    '') geodata
-  );
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nekoray";
   version = "3.26";
 
-  src = fetchSource {
-    name = "nekoray";
+  # the actual nekoray sources will be under the /nekoray subdirectory
+  # the sources of the fetched dependencies will be siblings of it
+  src = fetchFromGitHub {
+    owner = "MatsuriDayo";
+    repo = "nekoray";
     rev = finalAttrs.version;
-    hash = "sha256-fDm6fCI6XA4DHKCN3zm9B7Qbdh3LTHYGK8fPmeEnhjI=";
+    hash = "sha256-4zXVjFS4gYdegkR7uPFSvcxjorCBbecL9lkYZXJ5VSo=";
     fetchSubmodules = true;
+
+    postFetch = ''
+      mv $out nekoray
+      mkdir $out
+      mv nekoray $out/nekoray
+      cd $out/nekoray
+
+      substituteInPlace libs/get_source.sh --replace-fail \
+          './libs/get_source.sh' '. ./libs/get_source.sh'
+      . ./libs/get_source.sh
+
+      cd ..
+
+      find -type d -name .git -prune -execdir rm -r {} +
+
+      # upstream has some references to /nix/store inside this file for some reason
+      rm sing-box/.goreleaser.yaml
+    '';
   };
 
+  sourceRoot = "${finalAttrs.src.name}/nekoray";
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -111,16 +79,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 nekoray "$out/share/nekoray/nekoray"
-    mkdir -p "$out/bin"
-    ln -s "$out/share/nekoray/nekoray" "$out/bin"
 
     # nekoray looks for other files and cores in the same directory it's located at
     ln -s ${finalAttrs.passthru.nekoray-core}/bin/nekoray_core "$out/share/nekoray/nekoray_core"
     ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$out/share/nekoray/nekobox_core"
 
-    ${installGeodata}
+    install -Dm644 ${v2ray-geoip}/share/v2ray/geoip.dat "$out/share/nekoray/geoip.dat"
+    install -Dm644 ${v2ray-domain-list-community}/share/v2ray/geosite.dat "$out/share/nekoray/geosite.dat"
+    install -Dm644 ${sing-geoip}/share/sing-box/geoip.db "$out/share/nekoray/geoip.db"
+    install -Dm644 ${sing-geosite}/share/sing-box/geosite.db "$out/share/nekoray/geosite.db"
+
+    install -Dm644 "$src/nekoray/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
 
-    install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
+    mkdir -p "$out/bin"
+    ln -s "$out/share/nekoray/nekoray" "$out/bin/nekoray"
 
     runHook postInstall
   '';
@@ -128,27 +100,18 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = "nekoray";
-      desktopName = "nekoray";
+      desktopName = "NekoRay";
       exec = "nekoray";
       icon = "nekoray";
       comment = finalAttrs.meta.description;
       terminal = false;
-      categories = [
-        "Network"
-        "Application"
-      ];
+      categories = [ "Network" ];
     })
   ];
 
   passthru = {
-    nekobox-core = callPackage ./nekobox-core.nix {
-      inherit (finalAttrs) src version;
-      inherit extraSources;
-    };
-    nekoray-core = callPackage ./nekoray-core.nix {
-      inherit (finalAttrs) src version;
-      inherit extraSources;
-    };
+    nekobox-core = callPackage ./nekobox-core.nix { inherit (finalAttrs) version src; };
+    nekoray-core = callPackage ./nekoray-core.nix { inherit (finalAttrs) version src; };
   };
 
   meta = {
