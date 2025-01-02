From: "Danny Breyfogle" <27653146+dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hcp: init at 0.8.0
Date: Thu, 02 Jan 2025 09:08:26 +0000
Message-ID: <370162.patch.845e0e72b22e@nixpkgs.nixlore.dev>
In-Reply-To: <370162@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162/commits/845e0e72b22e1ca6b9d445605d57c80bf565307e
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcp/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcp/package.nix

diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
new file mode 100644
index 000000000000..1ddfcfc85a51
--- /dev/null
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  hcp,
+}:
+
+buildGoModule rec {
+  pname = "hcp";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "hcp";
+    tag = "v${version}";
+    hash = "sha256-YOOaQh1OsRn5EV9RmUdWWdHx5bMFC+a1qFzUGb6lpew=";
+  };
+
+  vendorHash = "sha256-/Nf180odZB5X3Fj4cfz0TdYEfGKtkkh4qI9eRfz+meQ=";
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "HashiCorp Cloud Platform CLI";
+    homepage = "https://github.com/hashicorp/hcp";
+    changelog = "https://github.com/hashicorp/hcp/releases/tag/v${version}";
+    mainProgram = "hcp";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      dbreyfogle
+    ];
+  };
+}
