From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbase58: init at 0.1.4
Date: Mon, 09 Sep 2024 18:19:11 +0000
Message-ID: <340834.patch.dc08f934bf4c@nixpkgs.nixlore.dev>
In-Reply-To: <340834@nixpkgs.nixlore.dev>
References: <340834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340834/commits/dc08f934bf4c395b1f84e1fa800da4d89baee5f4
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbase58/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libbase58/package.nix

diff --git a/pkgs/by-name/li/libbase58/package.nix b/pkgs/by-name/li/libbase58/package.nix
new file mode 100644
index 000000000000..94f7c4ec8bc7
--- /dev/null
+++ b/pkgs/by-name/li/libbase58/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libgcrypt,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbase58";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "bitcoin";
+    repo = "libbase58";
+    rev = "v${version}";
+    hash = "sha256-CU55V89GbcYnrhwTPFMd13EGeCk/x9nQswUZ2JsYsUU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [ libgcrypt ];
+
+  meta = {
+    description = "C library for Bitcoin's base58 encoding";
+    homepage = "https://github.com/bitcoin/libbase58";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nagy ];
+    mainProgram = "base58";
+    platforms = lib.platforms.all;
+  };
+}
