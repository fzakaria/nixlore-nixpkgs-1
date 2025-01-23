From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chglog: init at 0.6.2
Date: Thu, 23 Jan 2025 10:38:27 +0000
Message-ID: <376074.patch.3f53891ab3f7@nixpkgs.nixlore.dev>
In-Reply-To: <376074@nixpkgs.nixlore.dev>
References: <376074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376074/commits/3f53891ab3f7a6ed04532afbff57867a382f27fe
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chglog/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ch/chglog/package.nix

diff --git a/pkgs/by-name/ch/chglog/package.nix b/pkgs/by-name/ch/chglog/package.nix
new file mode 100644
index 000000000000..468ac4b66711
--- /dev/null
+++ b/pkgs/by-name/ch/chglog/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "chglog";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "goreleaser";
+    repo = "chglog";
+    tag = "v${version}";
+    hash = "sha256-A6PqsyYfhIu3DF1smD5NRLRwISUB806hMQNtDq0G/8Y=";
+  };
+
+  vendorHash = "sha256-CbpSlAQLHRyT5Uo9rY/gr+F2jAcqA9M8E8+l3PncdXE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.builtBy=nixpkgs"
+  ];
+
+  meta = {
+    description = "Changelog management library and tool";
+    homepage = "https://github.com/goreleaser/chglog";
+    changelog = "https://github.com/goreleaser/chglog/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ rewine ];
+    mainProgram = "chglog";
+  };
+}
