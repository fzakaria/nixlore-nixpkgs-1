From: "Julian Lobbes" <julian@lobbes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gobatmon: init at 0.4.0
Date: Thu, 12 Dec 2024 21:47:59 +0000
Message-ID: <364726.patch.5e5d231a4515@nixpkgs.nixlore.dev>
In-Reply-To: <364726@nixpkgs.nixlore.dev>
References: <364726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364726/commits/5e5d231a45156f25c00c37e17c86539fefd61fd9
X-GitHub-Login: ulinja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobatmon/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/go/gobatmon/package.nix

diff --git a/pkgs/by-name/go/gobatmon/package.nix b/pkgs/by-name/go/gobatmon/package.nix
new file mode 100644
index 000000000000..a8b15ec0e07d
--- /dev/null
+++ b/pkgs/by-name/go/gobatmon/package.nix
@@ -0,0 +1,30 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "gobatmon";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "ulinja";
+    repo = "gobatmon";
+    tag = "v${version}";
+    hash = "sha256-morcsU9RhY17XlaDC6J0uDRYiSYjnXquFjuOh7AEKkA=";
+  };
+
+  vendorHash = "sha256-WUTGAYigUjuZLHO1YpVhFSWpvULDZfGMfOXZQqVYAfs=";
+
+  meta = {
+    description = "Simple battery level monitor for Linux written in Go";
+    homepage = "https://github.com/ulinja/gobatmon";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ ulinja ];
+    mainProgram = "gobatmon";
+    downloadPage = "https://github.com/ulinja/gobatmon/releases/latest";
+    changelog = "https://github.com/ulinja/gobatmon/blob/v${version}/CHANGELOG.md";
+    platforms = lib.platforms.linux;
+  };
+}
