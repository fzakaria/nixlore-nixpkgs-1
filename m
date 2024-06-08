From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplex-chat: init at 5.8.0
Date: Sat, 08 Jun 2024 20:00:16 +0000
Message-ID: <318351.patch.d481150bcaaa@nixpkgs.nixlore.dev>
In-Reply-To: <318351@nixpkgs.nixlore.dev>
References: <318351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318351/commits/d481150bcaaaa13d07458611840bb7fda8f7c1d5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/si/simplex-chat/package.nix

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
new file mode 100644
index 000000000000..a6863384e652
--- /dev/null
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  zlib,
+  openssl,
+  gmpxx,
+  buildFHSEnv,
+}:
+let
+  simplex-chat = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "simplex-chat";
+    version = "5.8.0";
+
+    src = fetchurl {
+      url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${finalAttrs.version}/simplex-chat-ubuntu-22_04-x86-64";
+      hash = "sha256-L4vf71OjfZkjd0Ula5/eV5WCxYuI3eE7wKAFclyjEwE=";
+    };
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 $src $out/bin/simplex-chat
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Terminal application for SimpleX Chat";
+      mainProgram = "simplex-chat";
+      homepage = "https://simplex.chat";
+      changelog = "https://github.com/simplex-chat/simplex-chat/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ drupol ];
+      platforms = [ "x86_64-linux" ];
+    };
+  });
+in
+buildFHSEnv {
+  inherit (simplex-chat) pname version meta;
+
+  targetPkgs = pkgs: [
+    simplex-chat
+    openssl
+    gmpxx
+    zlib
+  ];
+
+  runScript = "simplex-chat";
+}
