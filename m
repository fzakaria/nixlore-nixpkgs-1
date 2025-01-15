From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vencloud: init at 0.0.1
Date: Wed, 15 Jan 2025 20:10:08 +0000
Message-ID: <374132.patch.d6b66eabf930@nixpkgs.nixlore.dev>
In-Reply-To: <374132@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132/commits/d6b66eabf93055e44e4ff281baabee315ef4d1c4
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vencloud/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ve/vencloud/package.nix

diff --git a/pkgs/by-name/ve/vencloud/package.nix b/pkgs/by-name/ve/vencloud/package.nix
new file mode 100644
index 000000000000..3f6306460060
--- /dev/null
+++ b/pkgs/by-name/ve/vencloud/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  nixosTests,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "vencloud";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Vencord";
+    repo = "Vencloud";
+    tag = "v${version}";
+    hash = "sha256-u++1qWH04MKipnTGo04FVS+HYcx52AWZpBcjiFMp+mY=";
+  };
+
+  vendorHash = "sha256-4g3mGMhsBaJ4N8SEj56sjAgfH5v8J2RD5c5tMLk5hGU=";
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) vencloud;
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Vencord's API for cloud settings sync";
+    homepage = "https://github.com/Vencord/Vencloud";
+    changelog = "https://github.com/Vencord/Vencloud/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "backend";
+  };
+}
