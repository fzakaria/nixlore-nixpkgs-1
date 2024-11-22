From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayclip: init at 0.4.2
Date: Fri, 22 Nov 2024 06:33:22 +0000
Message-ID: <358076.patch.d1b75dfc2611@nixpkgs.nixlore.dev>
In-Reply-To: <358076@nixpkgs.nixlore.dev>
References: <358076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358076/commits/d1b75dfc2611f72c57d16af1ce5efcfcd944bced
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8392c77b8f4869448c8f990d5e1de755caf8f08)
---
 pkgs/by-name/wa/wayclip/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayclip/package.nix

diff --git a/pkgs/by-name/wa/wayclip/package.nix b/pkgs/by-name/wa/wayclip/package.nix
new file mode 100644
index 000000000000..43e75ad16b87
--- /dev/null
+++ b/pkgs/by-name/wa/wayclip/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  nix-update-script,
+  wayland,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayclip";
+  version = "0.4.2";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromSourcehut {
+    owner = "~noocsharp";
+    repo = "wayclip";
+    rev = finalAttrs.version;
+    hash = "sha256-/xii/FF8JPv6KbMMxzww9AYqYJrpKYowsxQ5Bz7m+/M=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ wayland-scanner ];
+
+  buildInputs = [ wayland ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Wayland clipboard utility";
+    homepage = "https://sr.ht/~noocsharp/wayclip/";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "waycopy";
+    inherit (wayland.meta) platforms;
+  };
+})
