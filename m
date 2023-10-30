From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] portmaster: init at 1.6.23
Date: Mon, 30 Oct 2023 21:16:45 +0000
Message-ID: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454/commits/614c4028226b0e885b6df89c394661d15f11d1d7
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmaster/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/po/portmaster/package.nix

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
new file mode 100644
index 000000000000..af3af09e8f2d
--- /dev/null
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  iptables,
+}:
+
+buildGoModule rec {
+  pname = "portmaster";
+  version = "1.6.23";
+
+  src = fetchFromGitHub {
+    owner = "safing";
+    repo = "portmaster";
+    rev = "v${version}";
+    hash = "sha256-N7JljpWp6p9BsOI8Fh0sII0GzaBuhmTM/KBGAjZ8I2s=";
+  };
+
+  postPatch = ''
+    substituteInPlace service/updates/main.go --replace-fail 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'
+  '';
+
+  vendorHash = "sha256-HWoLfAWfZeHcVCp0q/AxJ3q/1KzOpoft2TZwaxORTL8=";
+
+  CGO_ENABLED = 0;
+
+  runtimeDependencies = [ iptables ];
+
+  ldflags =
+    let
+      BUILD_PATH = "github.com/safing/portbase/info";
+    in
+    [
+      "-X ${BUILD_PATH}.commit=v${version}"
+      "-X ${BUILD_PATH}.buildOptions="
+      "-X ${BUILD_PATH}.buildUser=nixpkgs"
+      "-X ${BUILD_PATH}.buildHost=hydra"
+      "-X ${BUILD_PATH}.buildDate=30.08.2024"
+      "-X ${BUILD_PATH}.buildSource=${src.gitRepoUrl}"
+    ];
+
+  # integration tests require root access
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/safing/portmaster/releases/tag/v${version}";
+    description = "Free and open-source application firewall that does the heavy lifting for you";
+    homepage = "https://safing.io";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      nyanbinary
+      griffi-gh
+    ];
+  };
+}
