From: "jasan" <jasan@jasan.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kamal-proxy: init at 0.9.1
Date: Sun, 08 Jun 2025 15:04:28 +0000
Message-ID: <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
In-Reply-To: <415043@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043/commits/768e7f8d16833e674dcad6e7879d017aa83ecc2e
X-GitHub-Login: jasanfarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: baileyluTCD <baileylu@tcd.ie>
Co-authored-by: Gaetan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/ka/kamal-proxy/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ka/kamal-proxy/package.nix

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
new file mode 100644
index 000000000000..8a929ff30c8b
--- /dev/null
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kamal-proxy";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "basecamp";
+    repo = "kamal-proxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oY1XwhoZx/GMg46nQAOK6tx9VzQoXTNdxE26FjBvbsg=";
+  };
+
+  vendorHash = "sha256-EDPHqVGkZeaV/9p3EywUkQTNbIdBkAjre9oxRi4c+WY=";
+
+  subPackages = [ "cmd/kamal-proxy" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight proxy server for Kamal";
+    homepage = "https://github.com/basecamp/kamal-proxy";
+    changelog = "https://github.com/basecamp/kamal-proxy/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "kamal-proxy";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ jasanfarah ];
+  };
+})
