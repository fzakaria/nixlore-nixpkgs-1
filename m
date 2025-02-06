From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memogram: init at 0.2.2
Date: Thu, 06 Feb 2025 09:14:19 +0000
Message-ID: <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <379792@nixpkgs.nixlore.dev>
References: <379792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379792/commits/98cc4354ee8de6cef8e0163f503dd3a0b9eb7a73
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memogram/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/me/memogram/package.nix

diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
new file mode 100644
index 000000000000..1fef943879bb
--- /dev/null
+++ b/pkgs/by-name/me/memogram/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "memogram";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "usememos";
+    repo = "telegram-integration";
+    tag = "v${version}";
+    hash = "sha256-CUo5fPWNE4FP1Dtwb1rPNSPP/CAJvYGYYIMAx/oeSOc=";
+  };
+
+  vendorHash = "sha256-BDGA7GpXS3/esBvb3+rC8ZgtER2OgBJ1bHZ6AHP/i4s=";
+
+  subPackages = [ "bin/memogram" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easy to use integration service for syncing messages and images from a Telegram bot into your Memos";
+    homepage = "https://github.com/usememos/telegram-integration";
+    changelog = "https://github.com/usememos/telegram-integration/releases/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ merrkry ];
+    mainProgram = "memogram";
+    platforms = lib.platforms.linux;
+  };
+}
