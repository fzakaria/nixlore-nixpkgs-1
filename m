From: "slashformotion" <slashformotion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount-format: init at 0.2.2
Date: Fri, 11 Dec 2026 19:55:44 +0000
Message-ID: <600986.patch.59616078e44c@nixpkgs.nixlore.dev>
In-Reply-To: <600986@nixpkgs.nixlore.dev>
References: <600986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600986/commits/59616078e44c4219e9c7166d4e174ece5625eae6
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beancount-format/package.nix | 93 ++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/be/beancount-format/package.nix

diff --git a/pkgs/by-name/be/beancount-format/package.nix b/pkgs/by-name/be/beancount-format/package.nix
new file mode 100644
index 000000000000..a026c5330bb8
--- /dev/null
+++ b/pkgs/by-name/be/beancount-format/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  python3,
+  nix-update-script,
+  testers,
+  runCommand,
+  beancount,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "beancount-format";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "trim21";
+    repo = "beancount-format";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-blVxEiFWmRl8hLTMIX/JrAZi9Rd8bKmrQPYCJObwGEQ=";
+  };
+
+  cargoHash = "sha256-ROm97txL7bTVEwyTW/cUfz5KKS900ukuHNLXXrlvu20=";
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9.]+)"
+    ];
+  };
+
+  doInstallCheck = true;
+  postInstallCheck = ''
+    $out/bin/beancount-format --help > /dev/null
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+
+    help = runCommand "${finalAttrs.pname}-help-test" { } ''
+      ${lib.getExe finalAttrs.finalPackage} --help > /dev/null
+      touch $out
+    '';
+
+    format =
+      # the goal is to make sure that after a formating, the file is still valid beancount "code"
+      runCommand "${finalAttrs.pname}-format-test"
+        {
+          nativeBuildInputs = [ beancount ];
+        }
+        ''
+          cat > ledger.beancount <<'EOF'
+          2024-01-01 open Assets:Cash
+          2024-01-01 open Expenses:Food
+
+          2024-01-02 * "Coffee"
+            Expenses:Food  5.00 EUR
+            Assets:Cash
+          EOF
+
+          set +e
+          ${lib.getExe finalAttrs.finalPackage} ledger.beancount
+          status=$?
+          set -e
+
+          if [ "$status" -ne 1 ]; then
+            echo "Expected exit code 1, got $status"
+            exit 1
+          fi
+
+          # check the the formated text does not change when formating again
+          ${lib.getExe finalAttrs.finalPackage} ledger.beancount
+          bean-check ledger.beancount
+
+          touch $out
+        '';
+
+  };
+
+  meta = {
+    description = "Beancount formater written in rust";
+    mainProgram = "beancount-format";
+    homepage = "https://github.com/trim21/beancount-format";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ slashformotion ];
+  };
+})
