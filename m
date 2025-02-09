From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nakama: init at 3.26.0 (#378552)
Date: Sun, 09 Feb 2025 11:29:56 +0000
Message-ID: <380606.patch.017e49d85f56@nixpkgs.nixlore.dev>
In-Reply-To: <380606@nixpkgs.nixlore.dev>
References: <380606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380606/commits/017e49d85f5692b731ca2ebe3143ea98499d40c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit faf4d8919ca2016dff309d70c1ea3b7f9a02c090)
---
 pkgs/by-name/na/nakama/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/na/nakama/package.nix

diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
new file mode 100644
index 000000000000..13eca0e5b416
--- /dev/null
+++ b/pkgs/by-name/na/nakama/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nakama";
+  version = "3.26.0";
+
+  src = fetchFromGitHub {
+    owner = "heroiclabs";
+    repo = "nakama";
+    tag = "v${version}";
+    hash = "sha256-so8N2gk4TfeJy30XxiXH7utXs8InvnXm68ZoSvFykQk=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Distributed server for social and realtime games and apps";
+    homepage = "https://heroiclabs.com/nakama/";
+    changelog = "https://github.com/heroiclabs/nakama/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.qxrein ];
+    mainProgram = "nakama";
+  };
+}
