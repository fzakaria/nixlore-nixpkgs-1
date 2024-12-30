From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robrix: init at 0.1.0-pre-alpha
Date: Mon, 30 Dec 2024 11:34:45 +0000
Message-ID: <369367.patch.8e975f307b6f@nixpkgs.nixlore.dev>
In-Reply-To: <369367@nixpkgs.nixlore.dev>
References: <369367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369367/commits/8e975f307b6f1defd0dcdb5642fc39fe973f0d20
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robrix/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ro/robrix/package.nix

diff --git a/pkgs/by-name/ro/robrix/package.nix b/pkgs/by-name/ro/robrix/package.nix
new file mode 100644
index 000000000000..f6712db1c07a
--- /dev/null
+++ b/pkgs/by-name/ro/robrix/package.nix
@@ -0,0 +1,30 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "robrix";
+  version = "0.1.0-unstable-2024-12-30";
+
+  src = fetchFromGitHub {
+    owner = "project-robius";
+    repo = "robrix";
+    rev = "5645e2804ad65cf9997c79eec4e24d0251070c6d";
+    hash = "sha256-5RMVnpG5eOC1SXyzJwJWZJcLd9CylFS6i/HhbT3KwZQ=";
+  };
+
+  cargoHash = "sha256-/qKsloCpH3EYYq+HCxa7VKRx3uV/YQMc17Z/bSK3jhk=";
+  useFetchCargoVendor = true;
+
+  meta = {
+    homepage = "https://github.com/project-robius/robrix";
+    changelog = "https://github.com/project-robius/robrix/releases/tag/v${version}";
+    description = "Robrix: a multi-platform Matrix chat client written in Rust using the Makepad UI toolkit and the Robius app dev framework";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    mainProgram = "";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
