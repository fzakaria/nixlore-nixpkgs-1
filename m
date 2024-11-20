From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] u-config: wrap with pkg-config-wrapper
Date: Wed, 20 Nov 2024 20:12:02 +0000
Message-ID: <357648.patch.a803886ec964@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/a803886ec964c88f0f444f5fe26fe4f7904d2252
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets the PKG_CONFIG_PATH correctly in dev shells utilising it.
---
 pkgs/by-name/u-/u-config/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix      | 4 ++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/u-/u-config/package.nix

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
new file mode 100644
index 000000000000..700e3caa83a8
--- /dev/null
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -0,0 +1,8 @@
+{
+  pkg-config-wrapper,
+  u-config-unwrapped,
+}:
+
+pkg-config-wrapper {
+  pkg-config = u-config-unwrapped;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69e1602007a6..c42920ca5fbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8093,6 +8093,10 @@ with pkgs;
     baseBinName = "pkgconf";
   };
 
+  u-config = callPackage ../by-name/u-/u-config/package.nix {
+    pkg-config-wrapper = callPackage ../build-support/pkg-config-wrapper;
+  };
+
   pkg-config = callPackage ../build-support/pkg-config-wrapper {
     pkg-config = pkg-config-unwrapped;
   };
