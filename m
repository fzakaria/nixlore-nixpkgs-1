From: "Riley Bruins" <ribru17@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ts_query_ls: init at 1.0.1
Date: Thu, 24 Oct 2024 03:53:39 +0000
Message-ID: <350834.patch.c9a3c08a8a51@nixpkgs.nixlore.dev>
In-Reply-To: <350834@nixpkgs.nixlore.dev>
References: <350834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350834/commits/c9a3c08a8a513b33a1de12b246e8ad4fc2ff553c
X-GitHub-Login: ribru17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ts/ts_query_ls/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ts/ts_query_ls/package.nix

diff --git a/pkgs/by-name/ts/ts_query_ls/package.nix b/pkgs/by-name/ts/ts_query_ls/package.nix
new file mode 100644
index 000000000000..e27a1aa42848
--- /dev/null
+++ b/pkgs/by-name/ts/ts_query_ls/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+}:
+let
+  pname = "ts_query_ls";
+  version = "1.0.1";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "ribru17";
+    repo = "ts_query_ls";
+    rev = "v${version}";
+    hash = "sha256-jhlFFNzGP9SNw4G2arGPQzQ7KQ4duCse/CQoK9lWaPk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  doCheck = false; # no tests
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-CgX8lPOX3ZvoSD4SuKR8MTpKvLrhIbzrXqlKrvY0xzE=";
+
+  meta = {
+    description = "LSP implementation for Tree-sitter's query files";
+    homepage = "https://github.com/ribru17/ts_query_ls";
+    changelog = "https://github.com/ribru17/ts_query_ls/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ribru17 ];
+    mainProgram = "ts_query_ls";
+  };
+}
