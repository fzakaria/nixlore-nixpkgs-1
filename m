From: "mmkaram" <mahdykaram@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mmkaram
Date: Fri, 15 Nov 2024 08:49:37 +0000
Message-ID: <356107.patch.bd5cbefce445@nixpkgs.nixlore.dev>
In-Reply-To: <356107@nixpkgs.nixlore.dev>
References: <356107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356107/commits/bd5cbefce4456bede8f5470945b931d6765cbb6d
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

railsy: add at 0.1.1
---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/ra/railsy/package.nix | 41 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ra/railsy/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5e2792825044..c80e9893c15e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14569,6 +14569,12 @@
     githubId = 16974598;
     name = "Mike Playle";
   };
+  mkaram = {
+    name = "Mahdy Karam";
+    email = "mahdykaram@outlook.com";
+    github = "mmkaram";
+    githubId = 64036912;
+  };
   mkazulak = {
     email = "kazulakm@gmail.com";
     github = "mulderr";
diff --git a/pkgs/by-name/ra/railsy/package.nix b/pkgs/by-name/ra/railsy/package.nix
new file mode 100644
index 000000000000..bed1fa9943ac
--- /dev/null
+++ b/pkgs/by-name/ra/railsy/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "railsy";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "mmkaram";
+    repo = "railsy";
+    rev = "ref/tags/v${version}";
+    hash = "sha256-rmU5/j2HpErcv+bSeskBSPb/CXXmPPf7cJq9+zAfnc0=";
+  };
+
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+  };
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
+
+  meta = {
+    description = "Temporary email client in Rust";
+    homepage = "https://mmkaram.github.io/railsy.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lib.maintainers.mmkaram ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4034e5937f2..1558c07eafe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5148,6 +5148,8 @@ with pkgs;
 
   rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
 
+  railsy = callPackage ../by-name/ra/railsy { };
+
   rapidgzip = with python3Packages; toPythonApplication rapidgzip;
 
   rar = callPackage ../tools/archivers/rar { };
