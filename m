From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hcloud-upload-image: init at 1.3.0
Date: Tue, 21 Jan 2025 14:42:37 +0000
Message-ID: <375551.patch.7e91237dc848@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551/commits/7e91237dc84820a6e1c45ad17163c076ad9a4569
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hc/hcloud-upload-image/package.nix        | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcloud-upload-image/package.nix

diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
new file mode 100644
index 000000000000..c58c1d65a937
--- /dev/null
+++ b/pkgs/by-name/hc/hcloud-upload-image/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+let
+  version = "1.3.0";
+in
+
+buildGoModule {
+  pname = "hcloud-upload-image";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "apricote";
+    repo = "hcloud-upload-image";
+    tag = "v${version}";
+    hash = "sha256-1u9tpzciYjB/EgBI81pg9w0kez7hHZON7+AHvfKW7k0=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-Xz2oOM/mhcA3OgbMaE9N6Bx3Gz1QlNVBTfGEox8Yc7A=";
+  subPackages = [ "." ];
+
+  meta = {
+    description = "Quickly upload any raw disk images into your Hetzner Cloud projects";
+    homepage = "https://github.com/apricote/hcloud-upload-image";
+    changelog = "https://github.com/apricote/hcloud-upload-image/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stephank ];
+    mainProgram = "hcloud-upload-image";
+  };
+}
