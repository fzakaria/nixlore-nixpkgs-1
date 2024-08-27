From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syndicate-server: init 0.46.0
Date: Tue, 27 Aug 2024 05:12:06 +0000
Message-ID: <337634.patch.2747b96cbdff@nixpkgs.nixlore.dev>
In-Reply-To: <337634@nixpkgs.nixlore.dev>
References: <337634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337634/commits/2747b96cbdff62cd75407411485118ab97d38924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.syndicate-lang.org/syndicate-lang/syndicate-rs
---
 pkgs/by-name/sy/syndicate-server/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sy/syndicate-server/package.nix

diff --git a/pkgs/by-name/sy/syndicate-server/package.nix b/pkgs/by-name/sy/syndicate-server/package.nix
new file mode 100644
index 000000000000..581ba32caf14
--- /dev/null
+++ b/pkgs/by-name/sy/syndicate-server/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "syndicate-server";
+  version = "0.46.0";
+  src = fetchFromGitea {
+    domain = "git.syndicate-lang.org";
+    owner = "syndicate-lang";
+    repo = "syndicate-rs";
+    rev = "${pname}-v${version}";
+    sha256 = "sha256-bTteZIlBSoQ1o5shgd9NeKVvEhZTyG3i2zbeVojWiO8=";
+  };
+  cargoHash = "sha256-SIpdFXTk6MC/drjCLaaa49BbGsvCMNbPGCfTxAlCo9c=";
+  nativeBuildInputs = [
+    pkg-config
+    versionCheckHook
+  ];
+  buildInputs = [ openssl ];
+
+  RUSTC_BOOTSTRAP = 1;
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Syndicate broker server";
+    homepage = "http://synit.org/";
+    license = lib.licenses.asl20;
+    mainProgram = "syndicate-server";
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+  };
+}
