From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix-diff: init at 1.0.1
Date: Mon, 19 May 2025 17:40:41 +0000
Message-ID: <408807.patch.32f7adad331d@nixpkgs.nixlore.dev>
In-Reply-To: <408807@nixpkgs.nixlore.dev>
References: <408807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408807/commits/32f7adad331db6f46d3ebfe966ad995cd1a8cd73
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lix-diff/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/lix-diff/package.nix

diff --git a/pkgs/by-name/li/lix-diff/package.nix b/pkgs/by-name/li/lix-diff/package.nix
new file mode 100644
index 000000000000..ac9809d0048a
--- /dev/null
+++ b/pkgs/by-name/li/lix-diff/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lix-diff";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "tgirlcloud";
+    repo = "lix-diff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-apjYXFdvxLZjhcN1wV7Y/LKNuWtWtCZM0h1VFg/znVo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-u3aFmPcceLP7yPdWWoPmOnQEbM0jhULs/kPweymQcZ8=";
+
+  meta = {
+    homepage = "https://github.com/isabelroses/lix-diff";
+    description = "lix plugin for diffing two generations";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "lix-diff";
+  };
+})
