From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] flutter: add riscv64 support via patches
Date: Fri, 10 May 2024 16:19:49 +0000
Message-ID: <310630.patch.deba39911575@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/deba39911575dc72b34f9650e9e13d5c90282bb9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/override-host-platform.patch      |  3 +-
 .../3_19/patches/add-riscv64-target.patch     | 28 +++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/flutter/versions/3_19/patches/add-riscv64-target.patch

diff --git a/pkgs/development/compilers/flutter/patches/override-host-platform.patch b/pkgs/development/compilers/flutter/patches/override-host-platform.patch
index 42c16791a561..9eead31f7f5b 100644
--- a/pkgs/development/compilers/flutter/patches/override-host-platform.patch
+++ b/pkgs/development/compilers/flutter/patches/override-host-platform.patch
@@ -2,7 +2,7 @@ diff --git a/packages/flutter_tools/lib/src/base/os.dart b/packages/flutter_tool
 index 1ce1951cef..1bd7602318 100644
 --- a/packages/flutter_tools/lib/src/base/os.dart
 +++ b/packages/flutter_tools/lib/src/base/os.dart
-@@ -260,7 +260,15 @@ class _PosixUtils extends OperatingSystemUtils {
+@@ -260,7 +260,16 @@ class _PosixUtils extends OperatingSystemUtils {
    @override
    String get pathVarSeparator => ':';
  
@@ -12,6 +12,7 @@ index 1ce1951cef..1bd7602318 100644
 +  HostPlatform? _hostPlatform = switch (const String.fromEnvironment('NIX_FLUTTER_HOST_PLATFORM')) {
 +    'x86_64-linux' => HostPlatform.linux_x64,
 +    'aarch64-linux' => HostPlatform.linux_arm64,
++    'riscv64-linux' => HostPlatform.linux_riscv64,
 +    'x86_64-darwin' => HostPlatform.darwin_x64,
 +    'aarch64-darwin' => HostPlatform.darwin_arm64,
 +    String value => throw ArgumentError.value(value, 'NIX_FLUTTER_HOST_PLATFORM', 'Unknown Nix host platform!'),
diff --git a/pkgs/development/compilers/flutter/versions/3_19/patches/add-riscv64-target.patch b/pkgs/development/compilers/flutter/versions/3_19/patches/add-riscv64-target.patch
new file mode 100644
index 000000000000..b1e46f873a48
--- /dev/null
+++ b/pkgs/development/compilers/flutter/versions/3_19/patches/add-riscv64-target.patch
@@ -0,0 +1,28 @@
+diff --git a/packages/flutter_tools/lib/src/base/os.dart b/packages/flutter_tools/lib/src/base/os.dart
+index c2ecba17d7..b2462ce5f7 100644
+--- a/packages/flutter_tools/lib/src/base/os.dart
++++ b/packages/flutter_tools/lib/src/base/os.dart
+@@ -629,6 +629,7 @@ enum HostPlatform {
+   darwin_x64,
+   darwin_arm64,
+   linux_x64,
++  linux_riscv64,
+   linux_arm64,
+   windows_x64,
+   windows_arm64;
+@@ -638,6 +639,7 @@ enum HostPlatform {
+       HostPlatform.darwin_x64 => 'x64',
+       HostPlatform.darwin_arm64 => 'arm64',
+       HostPlatform.linux_x64 => 'x64',
++      HostPlatform.linux_riscv64 => 'riscv64',
+       HostPlatform.linux_arm64 => 'arm64',
+       HostPlatform.windows_x64 => 'x64',
+       HostPlatform.windows_arm64 => 'arm64',
+@@ -650,6 +652,7 @@ String getNameForHostPlatform(HostPlatform platform) {
+     HostPlatform.darwin_x64 => 'darwin-x64',
+     HostPlatform.darwin_arm64 => 'darwin-arm64',
+     HostPlatform.linux_x64 => 'linux-x64',
++    HostPlatform.linux_riscv64 => 'linux-riscv64',
+     HostPlatform.linux_arm64 => 'linux-arm64',
+     HostPlatform.windows_x64 => 'windows-x64',
+     HostPlatform.windows_arm64 => 'windows-arm64',
