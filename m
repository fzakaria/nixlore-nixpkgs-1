From: "Danylo Kondratiev" <knightpp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] guile-json-rpc: init at 0.4.5a
Date: Mon, 21 Apr 2025 20:59:22 +0000
Message-ID: <400634.patch.61aebef93f17@nixpkgs.nixlore.dev>
In-Reply-To: <400634@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634/commits/61aebef93f175e1ace121f9f1af4fa92f0ae3a82
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-json-rpc/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-json-rpc/package.nix

diff --git a/pkgs/by-name/gu/guile-json-rpc/package.nix b/pkgs/by-name/gu/guile-json-rpc/package.nix
new file mode 100644
index 000000000000..3879ef48e371
--- /dev/null
+++ b/pkgs/by-name/gu/guile-json-rpc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  guile,
+  pkg-config,
+  guile-srfi-145,
+  guile-srfi-180,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-json-rpc";
+  version = "0.4.5a";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "rgherdt";
+    repo = "scheme-json-rpc";
+    tag = finalAttrs.version;
+    hash = "sha256-sTJxPxHKovMOxfu5jM/6EpB9RFpG+9E3388xeE2Fpgw=";
+  };
+
+  strictDeps = true;
+
+  propagatedBuildInputs = [
+    guile-srfi-145
+    guile-srfi-180
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    guile
+  ];
+
+  buildInputs = [
+    guile
+  ];
+
+  env.GUILE_AUTO_COMPILE = "0";
+
+  preConfigure = ''
+    cd guile
+  '';
+
+  meta = {
+    description = "A JSON-RPC implementation for Scheme";
+    homepage = "https://codeberg.org/rgherdt/scheme-json-rpc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knightpp ];
+    platforms = guile.meta.platforms;
+  };
+})
