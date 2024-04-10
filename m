From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fyne: init at 2.5.0
Date: Wed, 10 Apr 2024 03:58:22 +0000
Message-ID: <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010/commits/87798077cfdc6a8d139fd14d3f4031c49cfe4644
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fy/fyne/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fy/fyne/package.nix

diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
new file mode 100644
index 000000000000..76ea63dead12
--- /dev/null
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+
+  libGL,
+  libX11,
+  libXcursor,
+  libXinerama,
+  libXi,
+  libXrandr,
+  libXxf86vm,
+  pkg-config,
+  stdenv,
+  darwin,
+}:
+
+buildGoModule rec {
+  pname = "fyne";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "fyne-io";
+    repo = "fyne";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DUXCaPFMb6f7ROI8DC2RVCX12xf5F9MEtBJyi8CuoE4=";
+  };
+
+  vendorHash = "sha256-Mz+p2kpPtqFb/wDkwOdIUQ2fCvzWqTH49YRjWmSlF4M=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      libGL
+      libX11
+      libXcursor
+      libXinerama
+      libXi
+      libXrandr
+      libXxf86vm
+    ]
+    ++ (lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk_11_0.frameworks;
+      [
+        Carbon
+        Cocoa
+        Kernel
+        UserNotifications
+      ]
+    ));
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://fyne.io";
+    description = "Cross platform GUI toolkit in Go";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ greg ];
+    mainProgram = "fyne";
+  };
+}
