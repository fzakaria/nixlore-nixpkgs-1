From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kaput-cli: init at 2.5.0
Date: Tue, 03 Dec 2024 06:48:07 +0000
Message-ID: <361343.patch.e94d44a63dcd@nixpkgs.nixlore.dev>
In-Reply-To: <361343@nixpkgs.nixlore.dev>
References: <361343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361343/commits/e94d44a63dcd465fdaa9cf03834c965ff83862bf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaput-cli/package.nix      | 45 ++++++++++++++++++++++
 pkgs/development/node-packages/aliases.nix |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaput-cli/package.nix

diff --git a/pkgs/by-name/ka/kaput-cli/package.nix b/pkgs/by-name/ka/kaput-cli/package.nix
new file mode 100644
index 000000000000..a03f37ff97bf
--- /dev/null
+++ b/pkgs/by-name/ka/kaput-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kaput-cli";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "davidchalifoux";
+    repo = "kaput-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sy8k9L9rmiRFzvhLc+hYl9OqmmP8INLxMNRjAx7/V8g=";
+  };
+
+  cargoHash = "sha256-fnTcCVppI5wIzwG2fA8LjpC1+gTAhdRkWv/EQXUok0c=";
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/davidchalifoux/kaput-cli/releases/tag/v${version}";
+    description = "unofficial CLI client for Put.io";
+    homepage = "https://kaput.sh/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "kaput";
+  };
+}
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index a65be6e33ae7..a38d11119a23 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -124,6 +124,7 @@ mapAliases {
   ionic = throw "ionic was replaced by @ionic/cli"; # added 2023-08-19
   inherit (pkgs) jake; # added 2023-08-19
   inherit (pkgs) javascript-typescript-langserver; # added 2023-08-19
+  inherit (pkgs) kaput-cli; # added 2024-12-03
   karma = pkgs.karma-runner; # added 2023-07-29
   leetcode-cli = self.vsc-leetcode-cli; # added 2023-08-31
   inherit (pkgs) lv_font_conv; # added 2024-06-28
