From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xremap: init at 0.10.10
Date: Wed, 19 Feb 2025 23:59:59 +0000
Message-ID: <383512.patch.58f9393f9809@nixpkgs.nixlore.dev>
In-Reply-To: <383512@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512/commits/58f9393f9809e8a28727b1244191cc1ad02e6c27
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/xr/xremap/package.nix

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
new file mode 100644
index 000000000000..ad0aa28b9eea
--- /dev/null
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+}:
+let
+  pname = "xremap";
+  version = "0.10.10";
+
+  src = fetchFromGitHub {
+    owner = "xremap";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-U2TSx0O2T53lUiJNpSCUyvkG4Awa0+a4N6meFn09LbI=";
+  };
+
+  cargoHash = "sha256-8IVexszltzlBBShGkjZwyDKs02udrVpZEOwfzRzAraU=";
+
+  buildXremap =
+    {
+      suffix ? "",
+      features ? [ ],
+      descriptionSuffix ? "",
+    }:
+    assert descriptionSuffix != "" && features != [ ];
+    rustPlatform.buildRustPackage {
+      pname = "${pname}${suffix}";
+      inherit version src cargoHash;
+
+      nativeBuildInputs = [ pkg-config ];
+
+      buildNoDefaultFeatures = true;
+      buildFeatures = features;
+
+      useFetchCargoVendor = true;
+
+      meta = {
+        description =
+          "Key remapper for X11 and Wayland"
+          + lib.optionalString (descriptionSuffix != "") " (${descriptionSuffix} support)";
+        homepage = "https://github.com/xremap/xremap";
+        changelog = "https://github.com/xremap/xremap/blob/${src.tag}/CHANGELOG.md";
+        license = lib.licenses.mit;
+        mainProgram = "xremap";
+        maintainers = [ lib.maintainers.hakan-demirli ];
+        platforms = lib.platforms.linux;
+      };
+    };
+
+  variants = {
+    x11 = buildXremap {
+      features = [ "x11" ];
+      descriptionSuffix = "X11";
+    };
+    gnome = buildXremap {
+      suffix = "-gnome";
+      features = [ "gnome" ];
+      descriptionSuffix = "Gnome";
+    };
+    kde = buildXremap {
+      suffix = "-kde";
+      features = [ "kde" ];
+      descriptionSuffix = "KDE";
+    };
+    wlroots = buildXremap {
+      suffix = "-wlroots";
+      features = [ "wlroots" ];
+      descriptionSuffix = "wlroots";
+    };
+    hyprland = buildXremap {
+      suffix = "-hyprland";
+      features = [ "hypr" ];
+      descriptionSuffix = "Hyprland";
+    };
+  };
+
+in
+variants.wlroots.overrideAttrs (finalAttrs: {
+  passthru = {
+    gnome = variants.gnome;
+    kde = variants.kde;
+    wlroots = variants.wlroots;
+    hyprland = variants.hyprland;
+    x11 = variants.x11;
+  };
+})
