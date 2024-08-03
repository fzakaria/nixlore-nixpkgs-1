From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plandex-server: init at 1.1.1
Date: Sat, 03 Aug 2024 14:51:21 +0000
Message-ID: <332009.patch.8a95136690ca@nixpkgs.nixlore.dev>
In-Reply-To: <332009@nixpkgs.nixlore.dev>
References: <332009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332009/commits/8a95136690ca17e1e81b5159c15c505e40ff9538
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 081d6924b1b3c91942e73d531eea5852cd8c6bb3)
---
 pkgs/by-name/pl/plandex-server/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pl/plandex-server/package.nix

diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
new file mode 100644
index 000000000000..a1d0c846eb58
--- /dev/null
+++ b/pkgs/by-name/pl/plandex-server/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+buildGoModule rec {
+  pname = "plandex-server";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "plandex-ai";
+    repo = "plandex";
+    rev = "server/v${version}";
+    hash = "sha256-RVvgnQtb/asOjVpSZ3WndimsJ6foERMWS/YD20sghVE=";
+  };
+
+  postPatch = ''
+    substituteInPlace db/db.go \
+      --replace-fail "file://migrations" "file://$out/migrations"
+  '';
+
+  postInstall = ''
+    cp -r migrations $out/migrations
+  '';
+
+  nativeCheckInputs = [ git ];
+
+  sourceRoot = "${src.name}/app/server";
+
+  vendorHash = "sha256-uarTWteOoAjzEHSnbZo+fEPELerpuL7UNA5pdGP5CMY=";
+
+  meta = {
+    mainProgram = "plandex-server";
+    description = "AI driven development in your terminal. Designed for large, real-world tasks. The server part";
+    homepage = "https://plandex.ai/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ viraptor ];
+  };
+}
