From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kine: init at 0.13.2
Date: Tue, 08 Oct 2024 21:18:53 +0000
Message-ID: <347349.patch.8c245619f2fd@nixpkgs.nixlore.dev>
In-Reply-To: <347349@nixpkgs.nixlore.dev>
References: <347349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347349/commits/8c245619f2fd4e0d07af454f9854a4621f131b3d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kine/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ki/kine/package.nix

diff --git a/pkgs/by-name/ki/kine/package.nix b/pkgs/by-name/ki/kine/package.nix
new file mode 100644
index 000000000000..938adb99f754
--- /dev/null
+++ b/pkgs/by-name/ki/kine/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "kine";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "k3s-io";
+    repo = "kine";
+    rev = "v${version}";
+    hash = "sha256-KMyO9zZvQFyRaMtQ/d2Zgg6pG1SFIYWkzZgSZIqhiOQ=";
+  };
+
+  vendorHash = "sha256-kbMwLNBPJwFbUSZdYiWWdIZM8fclHDnRnxTTIXTIuHU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/k3s-io/kine/pkg/version.Version=v${version}"
+    "-X github.com/k3s-io/kine/pkg/version.GitCommit=unknown"
+  ];
+
+  env = {
+    "CGO_CFLAGS" = "-DSQLITE_ENABLE_DBSTAT_VTAB=1 -DSQLITE_USE_ALLOCA=1";
+  };
+
+  meta = {
+    description = "Kine is an etcdshim that translates etcd API to RDMS";
+    homepage = "https://github.com/k3s-io/kine";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ techknowlogick ];
+    mainProgram = "kine";
+  };
+}
