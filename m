From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xpaWithNvenc: move to by-name
Date: Sat, 19 Apr 2025 03:41:07 +0000
Message-ID: <399942.patch.8f0204a3196e@nixpkgs.nixlore.dev>
In-Reply-To: <399942@nixpkgs.nixlore.dev>
References: <399942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399942/commits/8f0204a3196e22eb163700c41fb4430d677c0ea0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpaWithNvenc/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix          | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpaWithNvenc/package.nix

diff --git a/pkgs/by-name/xp/xpaWithNvenc/package.nix b/pkgs/by-name/xp/xpaWithNvenc/package.nix
new file mode 100644
index 000000000000..169c3a657a19
--- /dev/null
+++ b/pkgs/by-name/xp/xpaWithNvenc/package.nix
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
index e02b83ccb7c4..7a48a2772667 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16819,10 +16819,6 @@ with pkgs;
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
   xpra = callPackage ../tools/X11/xpra { };
-  xpraWithNvenc = callPackage ../tools/X11/xpra {
-    withNvenc = true;
-    nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
-  };
   libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
 
   xmp = callPackage ../applications/audio/xmp {
