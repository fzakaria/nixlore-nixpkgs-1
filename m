From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nakama: init at 3.26.0
Date: Sat, 01 Feb 2025 14:07:38 +0000
Message-ID: <378552.patch.74abcedeaa18@nixpkgs.nixlore.dev>
In-Reply-To: <378552@nixpkgs.nixlore.dev>
References: <378552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378552/commits/74abcedeaa183f9dee3fb2fb436630e654c2da03
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/na/nakama/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/na/nakama/package.nix

diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
new file mode 100644
index 000000000000..419f7a16cf0d
--- /dev/null
+++ b/pkgs/by-name/na/nakama/package.nix
@@ -0,0 +1,38 @@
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
+    hash = "sha256-x5gT/mYVaYdeor+U37z1MjJ6zmb7yep/2tVJYgGXPYo=";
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
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.qxrein ];
+    mainProgram = "nakama";
+  };
+}
