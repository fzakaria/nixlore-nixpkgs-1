From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kagent: init at 0.2.2
Date: Tue, 29 Apr 2025 16:21:37 +0000
Message-ID: <402856.patch.76bd1f21bc50@nixpkgs.nixlore.dev>
In-Reply-To: <402856@nixpkgs.nixlore.dev>
References: <402856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402856/commits/76bd1f21bc50004829a6ef32ab1620288c5ce703
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kagent/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ka/kagent/package.nix

diff --git a/pkgs/by-name/ka/kagent/package.nix b/pkgs/by-name/ka/kagent/package.nix
new file mode 100644
index 000000000000..43de775cf56e
--- /dev/null
+++ b/pkgs/by-name/ka/kagent/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kagent";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "kagent-dev";
+    repo = "kagent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T/jmvEqHz1obpQehh0GYBuMdtFuaiaWuO+sMPPAypJE=";
+  };
+
+  vendorHash = "sha256-b/aXdojD/kdMAIWRtMsN0YOJuY31qb6W/wHdHOhZ0Oo=";
+  sourceRoot = "${finalAttrs.src.name}/go";
+  subPackages = [
+    "cli/cmd/kagent"
+  ];
+
+  env.CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/kagent-dev/kagent/go/cli/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Tool to interact with Kubernetes AI agents";
+    homepage = "https://github.com/kagent-dev/kagent";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nicolas-goudry ];
+    mainProgram = "kagent";
+    platforms = lib.platforms.all;
+  };
+})
