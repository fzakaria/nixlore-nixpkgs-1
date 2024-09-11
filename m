From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwlb: init at 0-unstable-2024-05-16
Date: Wed, 11 Sep 2024 09:38:59 +0000
Message-ID: <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
In-Reply-To: <341168@nixpkgs.nixlore.dev>
References: <341168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341168/commits/21ba7effdca5353799f884ee0cc56be47af57973
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlb/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/dw/dwlb/package.nix

diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
new file mode 100644
index 000000000000..c01e1f5dad41
--- /dev/null
+++ b/pkgs/by-name/dw/dwlb/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  wayland-scanner,
+  wayland-protocols,
+  unstableGitUpdater,
+  pixman,
+  fcft,
+  wayland,
+}:
+
+stdenv.mkDerivation {
+  pname = "dwlb";
+  version = "0-unstable-2024-05-16";
+
+  src = fetchFromGitHub {
+    owner = "kolunmi";
+    repo = "dwlb";
+    rev = "0daa1c1fdd82c4d790e477bf171e23ca2fdfa0cb";
+    hash = "sha256-Bu20IqRwBP1WRBgbcEQU4Q2BZ2FBnVaySOTsCn0iSSE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  env = {
+    PREFIX = placeholder "out";
+  };
+
+  buildInputs = [
+    wayland-scanner
+    wayland-protocols
+    pixman
+    fcft
+    wayland
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fast, feature-complete bar for dwl";
+    homepage = "https://github.com/kolunmi/dwlb";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "dwlb";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = wayland.meta.platforms;
+  };
+}
