From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yek: init at 0.16.0
Date: Sun, 19 Jan 2025 08:46:31 +0000
Message-ID: <374979.patch.5c416eb5fe5a@nixpkgs.nixlore.dev>
In-Reply-To: <374979@nixpkgs.nixlore.dev>
References: <374979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374979/commits/5c416eb5fe5a4912fa759c04f1bafd2048cfc012
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yek/package.nix | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ye/yek/package.nix

diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
new file mode 100644
index 000000000000..9c0f2b58df2c
--- /dev/null
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
+}:
+let
+  version = "0.16.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "yek";
+  version = version;
+
+  src = fetchFromGitHub {
+    owner = "bodo-run";
+    repo = "yek";
+    tag = "v${version}";
+    hash = "sha256-dboKZuY6mlFZu/xCoLXFJ4ARXyYs5/yOYeGkAnUKRX4=";
+  };
+  cargoHash = "sha256-3+jTzYwu9eHji8o4abLiiJGXtZYPfXtXeiZEZajxrVo=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  checkFlags = [
+    # Tests with git fail
+    "--skip=e2e_tests::test_git_boost_config"
+    "--skip=e2e_tests::test_git_integration"
+    "--skip=lib_tests::test_serialize_repo_with_git"
+    "--skip=priority_tests::test_get_recent_commit_times_empty_repo"
+    "--skip=priority_tests::test_get_recent_commit_times_with_git"
+    "--skip=priority_tests::test_get_recent_commit_times_git_failure"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Serialize text files for LLM consumption";
+    longDescription = ''
+      Tool to read text-based files, chunk them, and serialize them for LLM consumption.
+    '';
+    homepage = "https://github.com/bodo-run/yek";
+    changelog = "https://github.com/bodo-run/yek/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "yek";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
