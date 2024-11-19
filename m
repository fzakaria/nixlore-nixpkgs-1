From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go9p: init at 0.25.0
Date: Tue, 19 Nov 2024 15:48:38 +0000
Message-ID: <357312.patch.34845dd5f012@nixpkgs.nixlore.dev>
In-Reply-To: <357312@nixpkgs.nixlore.dev>
References: <357312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357312/commits/34845dd5f012d2de05b7e94a904c74542e489725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go9p/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/go9p/package.nix

diff --git a/pkgs/by-name/go/go9p/package.nix b/pkgs/by-name/go/go9p/package.nix
new file mode 100644
index 000000000000..9cb84797c96a
--- /dev/null
+++ b/pkgs/by-name/go/go9p/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "go9p";
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    owner = "knusbaum";
+    repo = "go9p";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-dqaj92LwHu5VRLLEvrUTFL9i61jG2qCARWBDMt9tGH8=";
+  };
+
+  vendorHash = "sha256-HupMxf8CXPhsnsQEnO1KsIJjY3l2jRJopQ2nVYhoYEE=";
+
+  meta = {
+    description = "Implementation of the 9p2000 protocol in Go";
+    homepage = "https://github.com/knusbaum/go9p";
+    license = lib.licenses.mit;
+    mainProgram = "mount9p";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+}
