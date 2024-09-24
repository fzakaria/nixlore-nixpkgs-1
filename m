From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: add devshell
Date: Tue, 24 Sep 2024 04:58:53 +0000
Message-ID: <344127.patch.00b6db5736b4@nixpkgs.nixlore.dev>
In-Reply-To: <344127@nixpkgs.nixlore.dev>
References: <344127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344127/commits/00b6db5736b4bfca991cfa8802c9120190c23bc5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/.envrc    | 1 +
 pkgs/by-name/sw/switch-to-configuration-ng/README.md | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/sw/switch-to-configuration-ng/.envrc

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/.envrc b/pkgs/by-name/sw/switch-to-configuration-ng/.envrc
new file mode 100644
index 000000000000..9a9a563f9202
--- /dev/null
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/.envrc
@@ -0,0 +1 @@
+use nix ../../../.. -A switch-to-configuration-ng
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/README.md b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
index 8230b47c9651..c930d8fce97d 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/README.md
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
@@ -1,3 +1,12 @@
 # switch-to-configuration-ng
 
 This program is a reimplementation of [switch-to-configuration](/nixos/modules/system/activation/switch-to-configuration.pl) in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.
+
+## Build in a devshell
+
+```
+cd ./pkgs/by-name/sw/switch-to-configuration-ng
+nix-shell ../../../.. -A switch-to-configuration-ng
+cd ./src
+cargo build
+```
