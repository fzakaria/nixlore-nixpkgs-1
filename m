From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-crosshair: init at 0.1.0-unstable-2024-05-09
Date: Thu, 30 May 2024 17:00:14 +0000
Message-ID: <315950.patch.cf33426f95ad@nixpkgs.nixlore.dev>
In-Reply-To: <315950@nixpkgs.nixlore.dev>
References: <315950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315950/commits/cf33426f95addae9a4b3b2aa1bdc775565bd0800
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-crosshair/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-crosshair/package.nix

diff --git a/pkgs/by-name/wl/wl-crosshair/package.nix b/pkgs/by-name/wl/wl-crosshair/package.nix
new file mode 100644
index 000000000000..1c993efa0898
--- /dev/null
+++ b/pkgs/by-name/wl/wl-crosshair/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage {
+  pname = "wl-crosshair";
+  version = "0.1.0-unstable-2024-05-09";
+
+  src = fetchFromGitHub {
+    owner = "lelgenio";
+    repo = "wl-crosshair";
+    rev = "39b716cf410a1b45006f50f32f8d63de5c43aedb";
+    hash = "sha256-q5key9BWJjJQqECrhflso9ZTzULBeScvromo0S4fjqE=";
+  };
+
+  cargoHash = "sha256-+QAvwnMMADj8Guo1idWj4uqmdxTLK95CB2BwP4QeQ18=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r ./cursors $out/share/cursors
+    wrapProgram $out/bin/wl-crosshair \
+      --set-default WL_CROSSHAIR_IMAGE_PATH $out/share/cursors/inverse-v.png
+  '';
+
+  meta = {
+    description = "A crosshair overlay for wlroots compositor";
+    homepage = "https://github.com/lelgenio/wl-crosshair";
+    license = lib.licenses.unfree; # didn't found a license
+    mainProgram = "wl-crosshair";
+    maintainers = with lib.maintainers; [ Guanran928 ];
+    platforms = lib.platforms.linux;
+  };
+}
