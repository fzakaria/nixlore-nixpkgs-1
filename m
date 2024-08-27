From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syndicate-server: init 0.46.0
Date: Tue, 27 Aug 2024 11:48:09 +0000
Message-ID: <337693.patch.3f4933c0be3d@nixpkgs.nixlore.dev>
In-Reply-To: <337693@nixpkgs.nixlore.dev>
References: <337693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337693/commits/3f4933c0be3d0276e657ac894e8fd6efd93e620a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.syndicate-lang.org/syndicate-lang/syndicate-rs
(cherry picked from commit 56fab16fa9ed795637b96cdd5688d58cf178f46a)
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
