From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoy: init at 2.2.0
Date: Fri, 20 Dec 2024 11:52:03 +0000
Message-ID: <366784.patch.3328bbbf5d2b@nixpkgs.nixlore.dev>
In-Reply-To: <366784@nixpkgs.nixlore.dev>
References: <366784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366784/commits/3328bbbf5d2b8df53bbe358e8cb19c639d32e32c
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahoy: update meta

ahoy: add passthru script
---
 pkgs/by-name/ah/ahoy/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ah/ahoy/package.nix

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
new file mode 100644
index 000000000000..a1bd10628946
--- /dev/null
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "ahoy";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ahoy-cli";
+    repo = "ahoy";
+    tag = "v${version}";
+    hash = "sha256-xwjfY9HudxVz3xEEyRPtWysbojtan56ABBL3KgG0J/8=";
+  };
+
+  # vendor folder exists
+  vendorHash = null;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Create self-documenting cli programs from YAML files";
+    homepage = "https://github.com/ahoy-cli/ahoy";
+    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "ahoy";
+  };
+}
