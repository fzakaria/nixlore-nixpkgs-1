From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-lighthouse: init at 12.3.0
Date: Mon, 02 Dec 2024 09:16:59 +0000
Message-ID: <361024.patch.99d0b95e6670@nixpkgs.nixlore.dev>
In-Reply-To: <361024@nixpkgs.nixlore.dev>
References: <361024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361024/commits/99d0b95e66701ccf5197f355ee7d767fc348bc46
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-lighthouse/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/go/google-lighthouse/package.nix

diff --git a/pkgs/by-name/go/google-lighthouse/package.nix b/pkgs/by-name/go/google-lighthouse/package.nix
new file mode 100644
index 000000000000..59d41097b220
--- /dev/null
+++ b/pkgs/by-name/go/google-lighthouse/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  chromium, # Can be overwritten to be (potentially) any Chromium implementation
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  makeWrapper,
+}:
+stdenv.mkDerivation rec {
+  pname = "google-lighthouse";
+  version = "12.3.0";
+
+  src = fetchFromGitHub {
+    owner = "GoogleChrome";
+    repo = "lighthouse";
+    tag = "v${version}";
+    hash = "sha256-q/5P/b47RpIwaNCLT30NXg7S8W56v9Z/QDOzJMDgQOo=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-a4LLrxg0TpQ3QNaMg3OVFTukdCmlOCJjTUt3paddaTM=";
+  };
+
+  yarnBuildScript = "build-report";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    chromium
+    nodejs
+  ];
+
+  postCheck = ''
+    yarn unit
+    yarn test-clients
+    yarn test-docs
+    yarn test-treemap
+  '';
+
+  postInstall = ''
+    wrapProgram "$out/bin/lighthouse" \
+      --set CHROME_PATH ${lib.getExe chromium}
+  '';
+
+  doDist = false;
+  meta = {
+    description = "Automated auditing, performance metrics, and best practices for the web";
+    homepage = "https://developer.chrome.com/docs/lighthouse/overview";
+    license = lib.licenses.asl20;
+    mainProgram = "lighthouse";
+    maintainers = with lib.maintainers; [ theCapypara ];
+  };
+}
