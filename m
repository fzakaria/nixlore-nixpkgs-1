From: "BirdeeHub" <birdee@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antifennel: init at 0.3.1
Date: Mon, 26 May 2025 06:15:22 +0000
Message-ID: <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
In-Reply-To: <411023@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023/commits/509a0e8a81cefeccd1fb4c4a39e1b2bec8930dfe
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/an/antifennel/package.nix

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/an/antifennel/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/an/antifennel/package.nix

diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
new file mode 100644
index 000000000000..860142d25466
--- /dev/null
+++ b/pkgs/by-name/an/antifennel/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  luajit,
+  luapkgs ? luajit.pkgs,
+  pandoc,
+  fennel-ls,
+  fetchFromSourcehut,
+}:
+stdenv.mkDerivation rec {
+  pname = "antifennel";
+  version = "0.3.1-unstable-2025-06-02";
+  src = fetchFromSourcehut {
+    owner = "~technomancy";
+    repo = "antifennel";
+    rev = "76b02c0252cfc8e2a56edea381f7f682b598ac37";
+    hash = "sha256-6gt89ZNm91JrQo/4/0CQLpkc4xux5OGQWg87cju4vCQ=";
+  };
+  nativeBuildInputs = [ pandoc ];
+  env.LUA = luapkgs.lua.interpreter;
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  checkInputs = [
+    luapkgs.luacheck
+    fennel-ls
+  ];
+  meta = {
+    mainProgram = "antifennel";
+    description = "Fennel decompiler which produces fennel code from lua code";
+    homepage = "https://git.sr.ht/~technomancy/antifennel";
+    changelog = "https://git.sr.ht/~technomancy/antifennel/tree/${src.rev}/item/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ birdee ];
+  };
+}
