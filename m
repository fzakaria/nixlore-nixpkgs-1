From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Create README.md
Date: Sat, 09 Nov 2024 07:44:08 +0000
Message-ID: <354700.patch.ae2208865df7@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/ae2208865df78d511ec0e8331c5c84941c71405e
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlmsg/README.md | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/dw/dwlmsg/README.md

diff --git a/pkgs/by-name/dw/dwlmsg/README.md b/pkgs/by-name/dw/dwlmsg/README.md
new file mode 100644
index 000000000000..876dece0d86c
--- /dev/null
+++ b/pkgs/by-name/dw/dwlmsg/README.md
@@ -0,0 +1,16 @@
+This package depends on DWL being built with the IPC patch found at https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch
+
+this requires the following to be included in your configuration.nix (or flake)
+
+....
+environment.systemPackages = with pkgs; [
+  (dwl.overrideAttrs (
+    attrs: {
+    patches = [ (fetchpatch {
+        url = "https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch";
+        sha256 = "sha256-c5225c483aa6217700d2649dd7f67478e2f5f0b60610cc3d0cc0ebedd8356fdf";
+      })
+      ];
+      }))
+    ];
+....
