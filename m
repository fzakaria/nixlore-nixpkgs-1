From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-linstor: init at 0.3.1
Date: Thu, 02 Jan 2025 17:44:01 +0000
Message-ID: <370315.patch.1465cc75e5cc@nixpkgs.nixlore.dev>
In-Reply-To: <370315@nixpkgs.nixlore.dev>
References: <370315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370315/commits/1465cc75e5cc2c7c3bdf954ce3d811abeeeb57a0
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kubectl-linstor: add update script
---
 pkgs/by-name/ku/kubectl-linstor/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-linstor/package.nix

diff --git a/pkgs/by-name/ku/kubectl-linstor/package.nix b/pkgs/by-name/ku/kubectl-linstor/package.nix
new file mode 100644
index 000000000000..1972af6b1af6
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-linstor/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "kubectl-linstor";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "piraeusdatastore";
+    repo = "kubectl-linstor";
+    tag = "v${version}";
+    hash = "sha256-1wXhrnQlOIg2mJi6DhHGcb+OxSblDq+V95pZ5bl72R4=";
+  };
+
+  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Plugin to control a LINSTOR cluster using kubectl";
+    homepage = "https://github.com/piraeusdatastore/kubectl-linstor";
+    changelog = "https://github.com/piraeusdatastore/kubectl-linstor/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "kubectl-linstor";
+  };
+}
