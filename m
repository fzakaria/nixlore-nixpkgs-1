From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] librist: fix darwin
Date: Wed, 04 Dec 2024 21:20:51 +0000
Message-ID: <361878.patch.c516d10f95d3@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/c516d10f95d38f3ed3df6ce5acd00dc5902d8eaf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://code.videolan.org/rist/librist/-/tags/v0.2.11 uses `brew` to
augment the include path which breaks with nixpkgs
---
 pkgs/by-name/li/librist/no-brew-darwin.diff | 14 ++++++++++++++
 pkgs/by-name/li/librist/package.nix         |  5 +++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/li/librist/no-brew-darwin.diff

diff --git a/pkgs/by-name/li/librist/no-brew-darwin.diff b/pkgs/by-name/li/librist/no-brew-darwin.diff
new file mode 100644
index 000000000000..dce4a5c4c628
--- /dev/null
+++ b/pkgs/by-name/li/librist/no-brew-darwin.diff
@@ -0,0 +1,14 @@
+diff --git a/meson.build b/meson.build
+index 05d00b3..b923958 100755
+--- a/meson.build
++++ b/meson.build
+@@ -39,7 +39,8 @@ deps = []
+ platform_files = []
+ inc = []
+ inc += include_directories('.', 'src', 'include/librist', 'include', 'contrib')
+-if (host_machine.system() == 'darwin')
++if (host_machine.system() == 'darwin'
++    and find_program('brew', required : false).found())
+ 	r = run_command('brew', '--prefix', check: true)
+ 	brewoutput = r.stdout().strip()
+ 	inc += include_directories(brewoutput + '/include')
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 77d1592e82af..2ec83378faeb 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-xWqyQl3peB/ENReMcDHzIdKXXCYOJYbhhG8tcSh36dY=";
   };
 
+  patches = [
+    # https://code.videolan.org/rist/librist/-/issues/192
+    ./no-brew-darwin.diff
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
