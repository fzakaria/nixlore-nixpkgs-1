From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opener: init at 0.1.5
Date: Wed, 11 Dec 2024 07:02:15 +0000
Message-ID: <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
In-Reply-To: <364141@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141/commits/e443609d45438a601d7a28fd14d472ca5301538f
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opener: update meta

opener: update src and add passthru script

opener: add env.VERSION

opener: update
---
 pkgs/by-name/op/opener/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/op/opener/package.nix

diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
new file mode 100644
index 000000000000..bc51a1e6062f
--- /dev/null
+++ b/pkgs/by-name/op/opener/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "opener";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "superbrothers";
+    repo = "opener";
+    tag = "v${version}";
+    hash = "sha256-pp2jn4J6gYyZky5rVBaai9sVVqvPgM+fGryseM58WEI=";
+  };
+
+  vendorHash = "sha256-xwMRWEwrG12QevVVTMC9OTdjIBoxR1AHkoa6OErPpF4=";
+
+  postPatch = ''
+    substituteInPlace opener.go \
+      --replace-fail \
+        'var version string' \
+        'var version string = "${version}"'
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Open URL in your local web browser from the SSH-connected remote environment";
+    homepage = "https://github.com/superbrothers/opener";
+    changelog = "https://github.com/superbrothers/opener/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "opener";
+  };
+}
