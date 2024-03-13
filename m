From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] buildcatrust: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:29 +0000
Message-ID: <295499.patch.f62d7a627cfb@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/f62d7a627cfb1b0f97536f6aa25409ae88fd0d3c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildcatrust/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bu/buildcatrust/package.nix

diff --git a/pkgs/by-name/bu/buildcatrust/package.nix b/pkgs/by-name/bu/buildcatrust/package.nix
new file mode 100644
index 000000000000..2154870c9630
--- /dev/null
+++ b/pkgs/by-name/bu/buildcatrust/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication buildcatrust
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f02a984216de..ecb356df5c12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -739,8 +739,6 @@ with pkgs;
 
   kdePackages = callPackage ../kde { };
 
-  buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
-
   probe-rs = callPackage ../development/tools/rust/probe-rs {
     inherit (darwin.apple_sdk.frameworks) AppKit;
     inherit (darwin) DarwinTools;
