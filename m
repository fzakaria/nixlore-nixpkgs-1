From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] nixos-option: add devShell
Date: Wed, 13 Nov 2024 20:35:23 +0000
Message-ID: <355748.patch.7e9e33e79c70@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/7e9e33e79c7003088af7bd7ee100d12df8c20017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.envrc    | 1 +
 pkgs/tools/nix/nixos-option/shell.nix | 7 +++++++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/tools/nix/nixos-option/.envrc
 create mode 100644 pkgs/tools/nix/nixos-option/shell.nix

diff --git a/pkgs/tools/nix/nixos-option/.envrc b/pkgs/tools/nix/nixos-option/.envrc
new file mode 100644
index 000000000000..1d953f4bd735
--- /dev/null
+++ b/pkgs/tools/nix/nixos-option/.envrc
@@ -0,0 +1 @@
+use nix
diff --git a/pkgs/tools/nix/nixos-option/shell.nix b/pkgs/tools/nix/nixos-option/shell.nix
new file mode 100644
index 000000000000..c779679a9b7c
--- /dev/null
+++ b/pkgs/tools/nix/nixos-option/shell.nix
@@ -0,0 +1,7 @@
+with import ../../../.. { };
+nixos-option.overrideAttrs (old: {
+  nativeBuildInputs = old.nativeBuildInputs ++ [
+    # hiprio so that it has a higher priority than the default unwrapped clang tools from clang if our stdenv is based on clang
+    (lib.hiPrio pkgs.buildPackages.clang-tools)
+  ];
+})
