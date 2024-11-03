From: "ixi2101" <77992676+ixi2101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hybridbar: init at 0.4.9
Date: Sun, 03 Nov 2024 18:20:24 +0000
Message-ID: <353456.patch.50ab91e9854c@nixpkgs.nixlore.dev>
In-Reply-To: <353456@nixpkgs.nixlore.dev>
References: <353456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353456/commits/50ab91e9854c1e6820b2058f8a2666122b3548e1
X-GitHub-Login: ixi2101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hybridbar/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/hy/hybridbar/package.nix

diff --git a/pkgs/by-name/hy/hybridbar/package.nix b/pkgs/by-name/hy/hybridbar/package.nix
new file mode 100644
index 000000000000..ce161b816d3b
--- /dev/null
+++ b/pkgs/by-name/hy/hybridbar/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  glib,
+  pango,
+  cairo,
+  gtk3,
+  gtk-layer-shell,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "HybridBar";
+  version = "0.4.9";
+
+  src = fetchFromGitHub {
+    owner = "vars1ty";
+    repo = "HybridBar";
+    rev = "v${version}";
+    hash = "sha256-e9QVDDN8AtCZYuYqef1rzLJ0mklaKXzxgj+ZqGrSYEY=";
+  };
+
+  cargoHash = "sha256-50Go2AJQqgG2chc70KqKJexffD1rpObXr85ZPAIqc/U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gtk-layer-shell
+    gtk3
+    glib
+    pango
+    cairo
+  ];
+
+  meta = {
+    description = "Status bar focused on wlroots Wayland compositors";
+    homepage = "https://github.com/vars1ty/HybridBar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ixi2101 ];
+    mainProgram = "hybrid-bar";
+  };
+}
