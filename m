From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uiua-unstable: init at 0.14.0-dev.6
Date: Sat, 07 Dec 2024 01:59:15 +0000
Message-ID: <362649.patch.36820058734b@nixpkgs.nixlore.dev>
In-Reply-To: <362649@nixpkgs.nixlore.dev>
References: <362649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362649/commits/36820058734bfbf9cbb9100cbf6be313d2939489
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/unstable.nix       | 7 +++++++
 pkgs/by-name/ui/uiua/update-unstable.sh | 4 ++++
 pkgs/top-level/all-packages.nix         | 2 ++
 3 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/ui/uiua/unstable.nix
 create mode 100755 pkgs/by-name/ui/uiua/update-unstable.sh

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
new file mode 100644
index 000000000000..c99ba356729a
--- /dev/null
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -0,0 +1,7 @@
+import ./generic.nix {
+  pname = "uiua-unstable";
+  version = "0.14.0-dev.6";
+  hash = "sha256-YRv4i014xD4d8YN5PuMsa06+7kZgISPBGkKrVLU5ZN0=";
+  cargoHash = "sha256-/CQD74mJUwGAiRf59YAznqYYHJtJEqDIFvSrVhvuuHs=";
+  updateScript = ./update-unstable.sh;
+}
diff --git a/pkgs/by-name/ui/uiua/update-unstable.sh b/pkgs/by-name/ui/uiua/update-unstable.sh
new file mode 100755
index 000000000000..ed64ae215c64
--- /dev/null
+++ b/pkgs/by-name/ui/uiua/update-unstable.sh
@@ -0,0 +1,4 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+nix-update --override-filename pkgs/by-name/ui/uiua/unstable.nix uiua-unstable
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fa01e74c2a6..8b3e9bd1f169 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7149,6 +7149,8 @@ with pkgs;
   babashka-unwrapped = callPackage ../development/interpreters/babashka { };
   babashka = callPackage ../development/interpreters/babashka/wrapped.nix { };
 
+  uiua-unstable = callPackage ../by-name/ui/uiua/unstable.nix { };
+
   # BQN interpreters and compilers
 
   mbqn = bqn;
