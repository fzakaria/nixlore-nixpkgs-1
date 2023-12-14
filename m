From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kubo: migrate to by-name
Date: Thu, 14 Dec 2023 23:10:16 +0000
Message-ID: <274321.patch.05b4972db0bf@nixpkgs.nixlore.dev>
In-Reply-To: <274321@nixpkgs.nixlore.dev>
References: <274321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274321/commits/05b4972db0bf91462b1e01b0c1ad234ff29c37d7
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/kubo/default.nix | 67 -------------------
 .../networking/kubo/test-repoVersion.nix      | 13 ----
 pkgs/by-name/ku/kubo/package.nix              | 67 +++++++++++++++++++
 pkgs/by-name/ku/kubo/test-repoVersion.nix     | 13 ++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 80 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/networking/kubo/default.nix
 delete mode 100644 pkgs/applications/networking/kubo/test-repoVersion.nix
 create mode 100644 pkgs/by-name/ku/kubo/package.nix
 create mode 100644 pkgs/by-name/ku/kubo/test-repoVersion.nix

diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
deleted file mode 100644
index 117fbc850d06..000000000000
--- a/pkgs/applications/networking/kubo/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, buildGoModule
-, fetchurl
-, nixosTests
-, callPackage
-}:
-
-buildGoModule rec {
-  pname = "kubo";
-  version = "0.24.0"; # When updating, also check if the repo version changed and adjust repoVersion below
-  rev = "v${version}";
-
-  passthru.repoVersion = "15"; # Also update kubo-migrator when changing the repo version
-
-  # Kubo makes changes to its source tarball that don't match the git source.
-  src = fetchurl {
-    url = "https://github.com/ipfs/kubo/releases/download/${rev}/kubo-source.tar.gz";
-    hash = "sha256-stSjLvg8G1EiXon3Qby4wLgbhX7Aaj9pnxcvE32/42k=";
-  };
-
-  # tarball contains multiple files/directories
-  postUnpack = ''
-    mkdir kubo-src
-    shopt -s extglob
-    mv !(kubo-src) kubo-src || true
-    cd kubo-src
-  '';
-
-  sourceRoot = ".";
-
-  subPackages = [ "cmd/ipfs" ];
-
-  passthru.tests = {
-    inherit (nixosTests) kubo;
-    repoVersion = callPackage ./test-repoVersion.nix {};
-  };
-
-  vendorHash = null;
-
-  outputs = [ "out" "systemd_unit" "systemd_unit_hardened" ];
-
-  postPatch = ''
-    substituteInPlace 'misc/systemd/ipfs.service' \
-      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
-    substituteInPlace 'misc/systemd/ipfs-hardened.service' \
-      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
-  '';
-
-  postInstall = ''
-    install --mode=444 -D 'misc/systemd/ipfs-api.socket' "$systemd_unit/etc/systemd/system/ipfs-api.socket"
-    install --mode=444 -D 'misc/systemd/ipfs-gateway.socket' "$systemd_unit/etc/systemd/system/ipfs-gateway.socket"
-    install --mode=444 -D 'misc/systemd/ipfs.service' "$systemd_unit/etc/systemd/system/ipfs.service"
-
-    install --mode=444 -D 'misc/systemd/ipfs-api.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-api.socket"
-    install --mode=444 -D 'misc/systemd/ipfs-gateway.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-gateway.socket"
-    install --mode=444 -D 'misc/systemd/ipfs-hardened.service' "$systemd_unit_hardened/etc/systemd/system/ipfs.service"
-  '';
-
-  meta = with lib; {
-    description = "An IPFS implementation in Go";
-    homepage = "https://ipfs.io/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    mainProgram = "ipfs";
-    maintainers = with maintainers; [ Luflosi fpletz ];
-  };
-}
diff --git a/pkgs/applications/networking/kubo/test-repoVersion.nix b/pkgs/applications/networking/kubo/test-repoVersion.nix
deleted file mode 100644
index 25fd8fcfbf43..000000000000
--- a/pkgs/applications/networking/kubo/test-repoVersion.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ runCommand, kubo }:
-
-runCommand "kubo-test-repoVersion" { } ''
-  export IPFS_PATH="$TMPDIR"
-  "${kubo}/bin/ipfs" init --empty-repo
-  declared_repo_version='${kubo.repoVersion}'
-  actual_repo_version="$(cat "$IPFS_PATH/version")"
-  if [ "$declared_repo_version" != "$actual_repo_version" ]; then
-    echo "kubo.repoVersion is not set correctly. It should be $actual_repo_version but is $declared_repo_version."
-    exit 1
-  fi
-  touch "$out"
-''
diff --git a/pkgs/by-name/ku/kubo/package.nix b/pkgs/by-name/ku/kubo/package.nix
new file mode 100644
index 000000000000..117fbc850d06
--- /dev/null
+++ b/pkgs/by-name/ku/kubo/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildGoModule
+, fetchurl
+, nixosTests
+, callPackage
+}:
+
+buildGoModule rec {
+  pname = "kubo";
+  version = "0.24.0"; # When updating, also check if the repo version changed and adjust repoVersion below
+  rev = "v${version}";
+
+  passthru.repoVersion = "15"; # Also update kubo-migrator when changing the repo version
+
+  # Kubo makes changes to its source tarball that don't match the git source.
+  src = fetchurl {
+    url = "https://github.com/ipfs/kubo/releases/download/${rev}/kubo-source.tar.gz";
+    hash = "sha256-stSjLvg8G1EiXon3Qby4wLgbhX7Aaj9pnxcvE32/42k=";
+  };
+
+  # tarball contains multiple files/directories
+  postUnpack = ''
+    mkdir kubo-src
+    shopt -s extglob
+    mv !(kubo-src) kubo-src || true
+    cd kubo-src
+  '';
+
+  sourceRoot = ".";
+
+  subPackages = [ "cmd/ipfs" ];
+
+  passthru.tests = {
+    inherit (nixosTests) kubo;
+    repoVersion = callPackage ./test-repoVersion.nix {};
+  };
+
+  vendorHash = null;
+
+  outputs = [ "out" "systemd_unit" "systemd_unit_hardened" ];
+
+  postPatch = ''
+    substituteInPlace 'misc/systemd/ipfs.service' \
+      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
+    substituteInPlace 'misc/systemd/ipfs-hardened.service' \
+      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
+  '';
+
+  postInstall = ''
+    install --mode=444 -D 'misc/systemd/ipfs-api.socket' "$systemd_unit/etc/systemd/system/ipfs-api.socket"
+    install --mode=444 -D 'misc/systemd/ipfs-gateway.socket' "$systemd_unit/etc/systemd/system/ipfs-gateway.socket"
+    install --mode=444 -D 'misc/systemd/ipfs.service' "$systemd_unit/etc/systemd/system/ipfs.service"
+
+    install --mode=444 -D 'misc/systemd/ipfs-api.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-api.socket"
+    install --mode=444 -D 'misc/systemd/ipfs-gateway.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-gateway.socket"
+    install --mode=444 -D 'misc/systemd/ipfs-hardened.service' "$systemd_unit_hardened/etc/systemd/system/ipfs.service"
+  '';
+
+  meta = with lib; {
+    description = "An IPFS implementation in Go";
+    homepage = "https://ipfs.io/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    mainProgram = "ipfs";
+    maintainers = with maintainers; [ Luflosi fpletz ];
+  };
+}
diff --git a/pkgs/by-name/ku/kubo/test-repoVersion.nix b/pkgs/by-name/ku/kubo/test-repoVersion.nix
new file mode 100644
index 000000000000..25fd8fcfbf43
--- /dev/null
+++ b/pkgs/by-name/ku/kubo/test-repoVersion.nix
@@ -0,0 +1,13 @@
+{ runCommand, kubo }:
+
+runCommand "kubo-test-repoVersion" { } ''
+  export IPFS_PATH="$TMPDIR"
+  "${kubo}/bin/ipfs" init --empty-repo
+  declared_repo_version='${kubo.repoVersion}'
+  actual_repo_version="$(cat "$IPFS_PATH/version")"
+  if [ "$declared_repo_version" != "$actual_repo_version" ]; then
+    echo "kubo.repoVersion is not set correctly. It should be $actual_repo_version but is $declared_repo_version."
+    exit 1
+  fi
+  touch "$out"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 065be3200f7b..3902a037d765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9902,8 +9902,6 @@ with pkgs;
 
   kubergrunt = callPackage ../applications/networking/cluster/kubergrunt { };
 
-  kubo = callPackage ../applications/networking/kubo { };
-
   kubo-migrator-all-fs-repo-migrations = callPackage ../applications/networking/kubo-migrator/all-migrations.nix { };
   kubo-migrator-unwrapped = callPackage ../applications/networking/kubo-migrator/unwrapped.nix { };
   kubo-migrator = callPackage ../applications/networking/kubo-migrator { };
