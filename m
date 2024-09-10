From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwok: init at 0.6.0
Date: Tue, 10 Sep 2024 13:25:55 +0000
Message-ID: <341012.patch.45299badd82b@nixpkgs.nixlore.dev>
In-Reply-To: <341012@nixpkgs.nixlore.dev>
References: <341012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341012/commits/45299badd82ba998663db64c31db907d79008fcc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwok/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwok/package.nix

diff --git a/pkgs/by-name/kw/kwok/package.nix b/pkgs/by-name/kw/kwok/package.nix
new file mode 100644
index 000000000000..cf11b9dadb0e
--- /dev/null
+++ b/pkgs/by-name/kw/kwok/package.nix
@@ -0,0 +1,29 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "kwok";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = "kwok";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-3g8enPxxh2SaxiDgDwJpAfSjv/iRoBRmTnXwDtuMdFA=";
+  };
+
+  vendorHash = "sha256-YVGXYN7PgGgBzxhx6piP3NHRAsR1/pCj97UWB21WNMg=";
+
+  doCheck = false; # docker is need for test
+
+  meta = {
+    description = "Simulate massive Kubernetes clusters with low resource usage locally without kubelet";
+    homepage = "https://kwok.sigs.k8s.io";
+    changelog = "https://github.com/kubernetes-sigs/kwok/releases/tag/v${version}";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+  };
+}
