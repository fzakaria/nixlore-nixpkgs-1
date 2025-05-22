From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-realname-diff: init at 0.4.0
Date: Thu, 22 May 2025 10:54:09 +0000
Message-ID: <409709.patch.e84ffe5654a4@nixpkgs.nixlore.dev>
In-Reply-To: <409709@nixpkgs.nixlore.dev>
References: <409709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409709/commits/e84ffe5654a4ba44b994336032b81e739c78072f
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ku/kubectl-realname-diff/package.nix      | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-realname-diff/package.nix

diff --git a/pkgs/by-name/ku/kubectl-realname-diff/package.nix b/pkgs/by-name/ku/kubectl-realname-diff/package.nix
new file mode 100644
index 000000000000..518250680ecc
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-realname-diff/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-realname-diff";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "hhiroshell";
+    repo = "kubectl-realname-diff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ej0O5tcHdXHzDSf6aHLgyeYGRv5RbXJMZcyHDyRjLV4=";
+  };
+
+  vendorHash = "sha256-XJZ9/JKj+WT3TffNP1Z0y5jws2wqZotzzV/1pk+AJkU=";
+
+  subPackages = [ "cmd/kubectl-realname_diff" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Diff live and local resources ignoring Kustomize suffixes";
+    mainProgram = "kubectl-realname_diff";
+    homepage = "https://github.com/hhiroshell/kubectl-realname-diff";
+    changelog = "https://github.com/hhiroshell/kubectl-realname-diff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
