From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-scale-applet: init at 2.0.0
Date: Thu, 03 Jul 2025 12:49:13 +0000
Message-ID: <422081.patch.00502f67b175@nixpkgs.nixlore.dev>
In-Reply-To: <422081@nixpkgs.nixlore.dev>
References: <422081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422081/commits/00502f67b17516e309f04b242be51f20631d9b53
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-scale-applet/package.nix | 62 ++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/gu/gui-scale-applet/package.nix

diff --git a/pkgs/by-name/gu/gui-scale-applet/package.nix b/pkgs/by-name/gu/gui-scale-applet/package.nix
new file mode 100644
index 000000000000..ce889b518ad6
--- /dev/null
+++ b/pkgs/by-name/gu/gui-scale-applet/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libcosmicAppHook,
+  just,
+  fetchpatch,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gui-scale-applet";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "gui-scale-applet";
+    tag = finalAttrs.version;
+    hash = "sha256-1zCANfgWgDkSTvpvgxzve/ErGel2WF1RxIhv/EdIxxo=";
+  };
+
+  cargoHash = "sha256-2yfeZKsakAeAtNcK8v7hqwMBm7o7HhiNU5mgPevhNvo=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
+  ];
+
+  patches = [
+    (fetchpatch {
+      name = "fix-icon-install.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/cosmic-utils/gui-scale-applet/pull/18.diff?full_index=1";
+      hash = "sha256-vP3yZsf5rDRTsi5PwZYmPOqGN6o9jySWlSt5/hXb/XA=";
+    })
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/gui-scale-applet"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/cosmic-utils/gui-scale-applet/releases/tag/${finalAttrs.version}";
+    description = "Tailscale applet for the COSMIC Desktop Environment";
+    homepage = "https://github.com/cosmic-utils/gui-scale-applet";
+    license = lib.licenses.bsd3;
+    mainProgram = "gui-scale-applet";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
