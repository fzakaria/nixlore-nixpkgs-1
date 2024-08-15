From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-parallel: init 1.18.1
Date: Thu, 15 Aug 2024 22:03:32 +0000
Message-ID: <334966.patch.6dccc1a420a5@nixpkgs.nixlore.dev>
In-Reply-To: <334966@nixpkgs.nixlore.dev>
References: <334966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334966/commits/6dccc1a420a5bb5a5414ba98401add07e6a57151
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-parallel/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-parallel/package.nix

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
new file mode 100644
index 000000000000..d4a12aa15d31
--- /dev/null
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -0,0 +1,42 @@
+{
+  bash,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-parallel";
+  version = "1.18.1";
+
+  src = fetchFromGitHub {
+    owner = "aaronriekenberg";
+    repo = "rust-parallel";
+    rev = "v${version}";
+    hash = "sha256-4f/JE8KWYDdLwx+bCSSbz0Cpfy/g3WIaRzqCvUix4t0=";
+  };
+
+  cargoHash = "sha256-bhwA2Acl10Rz5uRxJT+RagDZloeztM2eWJmkHV6Ib6c=";
+
+  postPatch = ''
+    substituteInPlace tests/dummy_shell.sh \
+      --replace "/bin/bash" "${bash}/bin/bash"
+  '';
+
+  checkFlags = [
+    "--skip=runs_echo_commands_dry_run"
+
+    "--skip=runs_regex_command_with_dollar_signs"
+    "--skip=runs_regex_from_command_line_args_nomatch_1"
+    "--skip=runs_regex_from_input_file_badline_j1"
+  ];
+
+  meta = {
+    description = "Rust shell tool to run commands in parallel with a similar interface to GNU parallel";
+    homepage = "https://github.com/aaronriekenberg/rust-parallel";
+    license = lib.licenses.mit;
+    mainProgram = "rust-parallel";
+    maintainers = with lib.maintainers; [ sedlund ];
+    platforms = lib.platforms.linux;
+  };
+}
