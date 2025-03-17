From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] git-wait: init at 0.4.0-unstable-2024-12-01
Date: Mon, 17 Mar 2025 20:55:23 +0000
Message-ID: <390765.patch.299cc9afd8ac@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/299cc9afd8ac1bbdb56edd5ea76bd821161bdf1d
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3f501d1e139003797426a7434311490aa5c96f6)
---
 pkgs/by-name/gi/git-wait/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-wait/package.nix

diff --git a/pkgs/by-name/gi/git-wait/package.nix b/pkgs/by-name/gi/git-wait/package.nix
new file mode 100644
index 000000000000..7af9e021c9ac
--- /dev/null
+++ b/pkgs/by-name/gi/git-wait/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  git,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-wait";
+  version = "0.4.0-unstable-2024-12-01";
+
+  src = fetchFromGitHub {
+    owner = "darshanparajuli";
+    repo = "git-wait";
+    # no tags upstream
+    rev = "1d610f694dd1cd4a0970e97b886053ffc7c76244";
+    hash = "sha256-Va917eD9M3oUVmLrDab6cx/LvmBlk95U4mRHqPpBB5I=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-tA0WjghBB2K71IlZ1u9K67tZWGe9VNFOfI2YdrqCUw0=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=tests::wait_if_index_lock_is_present"
+  ];
+
+  # versionCheckHook is too complex to use here
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ git ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    stdout=$(set -x; $out/bin/git-wait -v 2>&1)
+    if ! grep <<<"$stdout" -q ${lib.escapeShellArg git.version}; then
+      >&2 echo "ERROR: version check failed!" ${lib.escapeShellArg git.version} "was not found."
+      >&2 echo "Output was"
+      >&2 echo "$stdout"
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "A simple git wrapper that waits until index.lock file is removed when present before running the command";
+    homepage = "https://github.com/darshanparajuli/git-wait";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "git-wait";
+  };
+}
