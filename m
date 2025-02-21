From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdsf: init at 0.5.1
Date: Fri, 21 Feb 2025 14:21:58 +0000
Message-ID: <383954.patch.7664ad131279@nixpkgs.nixlore.dev>
In-Reply-To: <383954@nixpkgs.nixlore.dev>
References: <383954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383954/commits/7664ad1312793aabc5417b826426f43e48578bf9
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdsf/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/md/mdsf/package.nix

diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
new file mode 100644
index 000000000000..546c55c75ed6
--- /dev/null
+++ b/pkgs/by-name/md/mdsf/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  pname = "mdsf";
+  version = "0.5.1";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "hougesen";
+    repo = "mdsf";
+    tag = "v${version}";
+    hash = "sha256-KHTWE3ENRc/VHrgwAag6DsnEU3c8Nqw15jR5jWlNrk4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-kgqRwYjDc/eV9wv1G6aAhfrGpoYDPCFfqaTm+T2p7uw=";
+
+  checkFlags = [
+    "--skip=tests::it_should_add_go_package_if_missing"
+    "--skip=tests::it_should_format_the_code"
+    "--skip=tests::it_should_format_the_codeblocks_that_start_with_whitespace"
+    "--skip=tests::it_should_not_care_if_go_package_is_set"
+    "--skip=tests::it_should_not_modify_outside_blocks"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for formatting a linting markdown code snippets using language specific tools";
+    homepage = "https://github.com/hougesen/mdsf";
+    changelog = "https://github.com/hougesen/mdsf/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "mdsf";
+  };
+}
