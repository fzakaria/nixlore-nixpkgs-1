From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] veracrypt: 1.26.7 -> 1.26.14, move to pkgs/by-name
Date: Wed, 25 Sep 2024 17:49:03 +0000
Message-ID: <344488.patch.051f75f1a9de@nixpkgs.nixlore.dev>
In-Reply-To: <344488@nixpkgs.nixlore.dev>
References: <344488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344488/commits/051f75f1a9de50a16c2c26e62fb6edc2511ddbfe
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/veracrypt/default.nix  | 64 -------------------
 .../misc/veracrypt/fix-paths.patch            | 22 -------
 pkgs/by-name/ve/veracrypt/fix-paths.patch     | 22 +++++++
 pkgs/by-name/ve/veracrypt/package.nix         | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 86 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/applications/misc/veracrypt/default.nix
 delete mode 100644 pkgs/applications/misc/veracrypt/fix-paths.patch
 create mode 100644 pkgs/by-name/ve/veracrypt/fix-paths.patch
 create mode 100644 pkgs/by-name/ve/veracrypt/package.nix

diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
deleted file mode 100644
index a7b0eed9037b..000000000000
--- a/pkgs/applications/misc/veracrypt/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, makeself
-, yasm
-, fuse
-, wxGTK
-, lvm2
-, substituteAll
-, e2fsprogs
-, exfat
-, ntfs3g
-, btrfs-progs
-, pcsclite
-, wrapGAppsHook3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "veracrypt";
-  version = "1.26.7";
-
-  src = fetchurl {
-    url = "https://launchpad.net/${pname}/trunk/${lib.toLower version}/+download/VeraCrypt_${version}_Source.tar.bz2";
-    sha256 = "sha256-920nsYJBTg1P2ba1n76iiyXbb6afK7z/ouwmmxqGX2U=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
-      ext2 = "${e2fsprogs}/bin/mkfs.ext2";
-      ext3 = "${e2fsprogs}/bin/mkfs.ext3";
-      ext4 = "${e2fsprogs}/bin/mkfs.ext4";
-      exfat = "${exfat}/bin/mkfs.exfat";
-      ntfs = "${ntfs3g}/bin/mkfs.ntfs";
-      btrfs = "${btrfs-progs}/bin/mkfs.btrfs";
-    })
-  ];
-
-  sourceRoot = "src";
-
-  nativeBuildInputs = [ makeself pkg-config yasm wrapGAppsHook3 ];
-  buildInputs = [ fuse lvm2 wxGTK pcsclite ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    install -Dm 755 Main/${pname} "$out/bin/${pname}"
-    install -Dm 444 Resources/Icons/VeraCrypt-256x256.xpm "$out/share/pixmaps/${pname}.xpm"
-    install -Dm 444 License.txt -t "$out/share/doc/${pname}/"
-    install -d $out/share/applications
-    substitute Setup/Linux/${pname}.desktop $out/share/applications/${pname}.desktop \
-      --replace "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt" \
-      --replace "Icon=veracrypt" "Icon=veracrypt.xpm"
-  '';
-
-  meta = with lib; {
-    description = "Free Open-Source filesystem on-the-fly encryption";
-    homepage = "https://www.veracrypt.fr/";
-    license = with licenses; [ asl20 /* and */ unfree /* TrueCrypt License version 3.0 */ ];
-    maintainers = with maintainers; [ dsferruzza ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/veracrypt/fix-paths.patch b/pkgs/applications/misc/veracrypt/fix-paths.patch
deleted file mode 100644
index 56b4fc483804..000000000000
--- a/pkgs/applications/misc/veracrypt/fix-paths.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --color --unified --recursive --text a/Core/VolumeCreator.h b/Core/VolumeCreator.h
---- a/Core/VolumeCreator.h	2021-06-20 20:54:50.725210056 +0300
-+++ b/Core/VolumeCreator.h	2021-06-20 20:58:46.117742419 +0300
-@@ -77,12 +77,12 @@
- 				switch (fsType)
- 				{
- 	#if defined (TC_LINUX)
--				case VolumeCreationOptions::FilesystemType::Ext2:		return "mkfs.ext2";
--				case VolumeCreationOptions::FilesystemType::Ext3:		return "mkfs.ext3";
--				case VolumeCreationOptions::FilesystemType::Ext4:		return "mkfs.ext4";
--				case VolumeCreationOptions::FilesystemType::NTFS:		return "mkfs.ntfs";
--				case VolumeCreationOptions::FilesystemType::exFAT:		return "mkfs.exfat";
--				case VolumeCreationOptions::FilesystemType::Btrfs:		return "mkfs.btrfs";
-+				case VolumeCreationOptions::FilesystemType::Ext2:		return "@ext2@";
-+				case VolumeCreationOptions::FilesystemType::Ext3:		return "@ext3@";
-+				case VolumeCreationOptions::FilesystemType::Ext4:		return "@ext4@";
-+				case VolumeCreationOptions::FilesystemType::NTFS:		return "@ntfs@";
-+				case VolumeCreationOptions::FilesystemType::exFAT:		return "@exfat@";
-+				case VolumeCreationOptions::FilesystemType::Btrfs:		return "@btrfs@";
- 	#elif defined (TC_MACOSX)
- 				case VolumeCreationOptions::FilesystemType::MacOsExt:	return "newfs_hfs";
- 				case VolumeCreationOptions::FilesystemType::exFAT:		return "newfs_exfat";
diff --git a/pkgs/by-name/ve/veracrypt/fix-paths.patch b/pkgs/by-name/ve/veracrypt/fix-paths.patch
new file mode 100644
index 000000000000..56b4fc483804
--- /dev/null
+++ b/pkgs/by-name/ve/veracrypt/fix-paths.patch
@@ -0,0 +1,22 @@
+diff --color --unified --recursive --text a/Core/VolumeCreator.h b/Core/VolumeCreator.h
+--- a/Core/VolumeCreator.h	2021-06-20 20:54:50.725210056 +0300
++++ b/Core/VolumeCreator.h	2021-06-20 20:58:46.117742419 +0300
+@@ -77,12 +77,12 @@
+ 				switch (fsType)
+ 				{
+ 	#if defined (TC_LINUX)
+-				case VolumeCreationOptions::FilesystemType::Ext2:		return "mkfs.ext2";
+-				case VolumeCreationOptions::FilesystemType::Ext3:		return "mkfs.ext3";
+-				case VolumeCreationOptions::FilesystemType::Ext4:		return "mkfs.ext4";
+-				case VolumeCreationOptions::FilesystemType::NTFS:		return "mkfs.ntfs";
+-				case VolumeCreationOptions::FilesystemType::exFAT:		return "mkfs.exfat";
+-				case VolumeCreationOptions::FilesystemType::Btrfs:		return "mkfs.btrfs";
++				case VolumeCreationOptions::FilesystemType::Ext2:		return "@ext2@";
++				case VolumeCreationOptions::FilesystemType::Ext3:		return "@ext3@";
++				case VolumeCreationOptions::FilesystemType::Ext4:		return "@ext4@";
++				case VolumeCreationOptions::FilesystemType::NTFS:		return "@ntfs@";
++				case VolumeCreationOptions::FilesystemType::exFAT:		return "@exfat@";
++				case VolumeCreationOptions::FilesystemType::Btrfs:		return "@btrfs@";
+ 	#elif defined (TC_MACOSX)
+ 				case VolumeCreationOptions::FilesystemType::MacOsExt:	return "newfs_hfs";
+ 				case VolumeCreationOptions::FilesystemType::exFAT:		return "newfs_exfat";
diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
new file mode 100644
index 000000000000..8e54871fbef1
--- /dev/null
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, makeself
+, yasm
+, fuse
+, wxGTK32
+, lvm2
+, substituteAll
+, e2fsprogs
+, exfat
+, ntfs3g
+, btrfs-progs
+, pcsclite
+, wrapGAppsHook3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "veracrypt";
+  version = "1.26.14";
+
+  src = fetchurl {
+    url = "https://launchpad.net/veracrypt/trunk/${lib.toLower finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
+    hash = "sha256-2oetZxTXF+vdwlJww4txiVAcKvlxjupkp64bwKPMruE=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      ext2 = "${e2fsprogs}/bin/mkfs.ext2";
+      ext3 = "${e2fsprogs}/bin/mkfs.ext3";
+      ext4 = "${e2fsprogs}/bin/mkfs.ext4";
+      exfat = "${exfat}/bin/mkfs.exfat";
+      ntfs = "${ntfs3g}/bin/mkfs.ntfs";
+      btrfs = "${btrfs-progs}/bin/mkfs.btrfs";
+    })
+  ];
+
+  sourceRoot = "src";
+
+  nativeBuildInputs = [ makeself pkg-config yasm wrapGAppsHook3 ];
+  buildInputs = [ fuse lvm2 wxGTK32 pcsclite ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    install -Dm 755 Main/veracrypt "$out/bin/veracrypt"
+    install -Dm 444 Resources/Icons/VeraCrypt-256x256.xpm "$out/share/pixmaps/veracrypt.xpm"
+    install -Dm 444 License.txt -t "$out/share/doc/veracrypt/"
+    install -d $out/share/applications
+    substitute Setup/Linux/veracrypt.desktop $out/share/applications/veracrypt.desktop \
+      --replace "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt" \
+      --replace "Icon=veracrypt" "Icon=veracrypt.xpm"
+  '';
+
+  meta = with lib; {
+    description = "Free Open-Source filesystem on-the-fly encryption";
+    homepage = "https://www.veracrypt.fr/";
+    license = with licenses; [ asl20 /* and */ unfree /* TrueCrypt License version 3.0 */ ];
+    maintainers = with maintainers; [ dsferruzza ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bca02a560764..5fe67c47924e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13885,10 +13885,6 @@ with pkgs;
 
   hitch = callPackage ../servers/hitch { };
 
-  veracrypt = callPackage ../applications/misc/veracrypt {
-    wxGTK = wxGTK32;
-  };
-
   veryfasttree = callPackage ../applications/science/biology/veryfasttree { };
 
   viceroy = callPackage ../development/tools/viceroy {
