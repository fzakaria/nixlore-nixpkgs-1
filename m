From: "id3v1669" <nico@nico.ni>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: add optional patch to support sudo-rs
Date: Thu, 18 Apr 2024 17:36:48 +0000
Message-ID: <305102.patch.06d3bf99576f@nixpkgs.nixlore.dev>
In-Reply-To: <305102@nixpkgs.nixlore.dev>
References: <305102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305102/commits/06d3bf99576fb6f1b9b47da588e8801a19156daf
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/veracrypt/default.nix   |  3 ++-
 pkgs/applications/misc/veracrypt/sudo-rs.patch | 12 ++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/veracrypt/sudo-rs.patch

diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
index 66aca8645adc..c521fc5c7609 100644
--- a/pkgs/applications/misc/veracrypt/default.nix
+++ b/pkgs/applications/misc/veracrypt/default.nix
@@ -14,6 +14,7 @@
 , btrfs-progs
 , pcsclite
 , wrapGAppsHook
+, withSudoRsPatch ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
       ntfs = "${ntfs3g}/bin/mkfs.ntfs";
       btrfs = "${btrfs-progs}/bin/mkfs.btrfs";
     })
-  ];
+  ] ++ lib.optional withSudoRsPatch (lib.singleton ./sudo-rs.patch);
 
   sourceRoot = "src";
 
diff --git a/pkgs/applications/misc/veracrypt/sudo-rs.patch b/pkgs/applications/misc/veracrypt/sudo-rs.patch
new file mode 100644
index 000000000000..cac4eb5387f2
--- /dev/null
+++ b/pkgs/applications/misc/veracrypt/sudo-rs.patch
@@ -0,0 +1,12 @@
+diff '--color=auto' -urN a/Core/Unix/CoreService.cpp b/Core/Unix/CoreService.cpp
+--- a/Core/Unix/CoreService.cpp	2024-04-18 22:51:05.955873091 +0800
++++ b/Core/Unix/CoreService.cpp	2024-04-18 23:04:18.650426107 +0800
+@@ -413,7 +413,7 @@
+ 					if (appPath.empty())
+ 						appPath = "veracrypt";
+ 
+-					const char *args[] = { "sudo", "-S", "-p", "", appPath.c_str(), TC_CORE_SERVICE_CMDLINE_OPTION, nullptr };
++					const char *args[] = { "sudo", "-S", appPath.c_str(), TC_CORE_SERVICE_CMDLINE_OPTION, nullptr };
+ 					execvp (args[0], ((char* const*) args));
+ 					throw SystemException (SRC_POS, args[0]);
+ 				}
