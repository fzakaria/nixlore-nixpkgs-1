From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xpraWithNvenc: move to by-name
Date: Sat, 19 Apr 2025 04:02:39 +0000
Message-ID: <399944.patch.5b5c0ecf8683@nixpkgs.nixlore.dev>
In-Reply-To: <399944@nixpkgs.nixlore.dev>
References: <399944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399944/commits/5b5c0ecf868304664b0cc5898a386cf6149a11dd
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpraWithNvenc/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix           | 5 -----
 2 files changed, 8 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpraWithNvenc/package.nix

diff --git a/pkgs/by-name/xp/xpraWithNvenc/package.nix b/pkgs/by-name/xp/xpraWithNvenc/package.nix
new file mode 100644
index 000000000000..169c3a657a19
--- /dev/null
+++ b/pkgs/by-name/xp/xpraWithNvenc/package.nix
@@ -0,0 +1,8 @@
+{
+  xpra,
+  linuxPackages,
+}:
+xpra.override {
+  withNvenc = true;
+  nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57ff98525525..42c4df87aaeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16818,11 +16818,6 @@ with pkgs;
 
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
-  xpraWithNvenc = callPackage ../tools/X11/xpra {
-    withNvenc = true;
-    nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
-  };
-
   xmp = callPackage ../applications/audio/xmp {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
   };
