From: "kototama" <kototama@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cabal-cli: init at 15.0.2
Date: Fri, 04 Oct 2024 19:33:16 +0000
Message-ID: <346496.patch.c3ea05dab6b9@nixpkgs.nixlore.dev>
In-Reply-To: <346496@nixpkgs.nixlore.dev>
References: <346496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346496/commits/c3ea05dab6b97be8a23be72d007c79a85496fa24
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cabal-cli/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ca/cabal-cli/package.nix

diff --git a/pkgs/by-name/ca/cabal-cli/package.nix b/pkgs/by-name/ca/cabal-cli/package.nix
new file mode 100644
index 000000000000..11cb241ad18f
--- /dev/null
+++ b/pkgs/by-name/ca/cabal-cli/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+let
+  version = "15.0.2";
+  pname = "cabal-cli";
+in
+buildNpmPackage {
+  inherit version pname;
+
+  src = fetchFromGitHub {
+    owner = "cabal-club";
+    repo = "cabal-cli";
+    rev = "v${version}";
+    hash = "sha256-DZ+F+pgPc8WuiBhLgxNO5es5lA996fJdvZyg6QjfrHg=";
+  };
+
+  npmDepsHash = "sha256-Oqyx6pytDrYg1JbHawKxnnWEJxaFUaM9LcREizh3LFQ=";
+
+  dontNpmBuild = true;
+
+  env.NODE_OPTIONS = "--openssl-legacy-provider";
+
+  meta = {
+    description = "Terminal client for Cabal, the p2p chat platform";
+    homepage = "https://cabal.chat";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ kototama ];
+  };
+}
