From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusternet: init at 0.17.1
Date: Wed, 20 Nov 2024 19:56:45 +0000
Message-ID: <357644.patch.0fb01611f304@nixpkgs.nixlore.dev>
In-Reply-To: <357644@nixpkgs.nixlore.dev>
References: <357644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357644/commits/0fb01611f304e196dc58a2d42d18330584f73366
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clusternet/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cl/clusternet/package.nix

diff --git a/pkgs/by-name/cl/clusternet/package.nix b/pkgs/by-name/cl/clusternet/package.nix
new file mode 100644
index 000000000000..8e574e575a73
--- /dev/null
+++ b/pkgs/by-name/cl/clusternet/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "clusternet";
+  version = "0.17.1";
+
+  src = fetchFromGitHub {
+    owner = "clusternet";
+    repo = "clusternet";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ZjFybox6BeezDj+Jvb6MRfaTRozpXGUIG1n1GDVS4aM=";
+  };
+
+  vendorHash = "sha256-hY4bgQXwKjL4UT3omDYuxy9xN9XOr00mMvGssKOSsG4=";
+
+  ldFlags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CNCF Sandbox Project for managing your Kubernetes clusters";
+    homepage = "https://github.com/clusternet/clusternet";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+  };
+}
