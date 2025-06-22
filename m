From: "blackzeshi" <sergey_zhuzhgov@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] semgrep: 1.104.0 -> 1.126.0
Date: Sun, 22 Jun 2025 17:50:53 +0000
Message-ID: <419050.patch.bae6a927b8e2@nixpkgs.nixlore.dev>
In-Reply-To: <419050@nixpkgs.nixlore.dev>
References: <419050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419050/commits/bae6a927b8e2674eed78a78f0c7d5f23b57b6182
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/common.nix | 4 ++--
 pkgs/development/python-modules/semgrep/update.sh  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/common.nix b/pkgs/development/python-modules/semgrep/common.nix
index 6c687b88db1e..d7aeb18482cd 100644
--- a/pkgs/development/python-modules/semgrep/common.nix
+++ b/pkgs/development/python-modules/semgrep/common.nix
@@ -1,9 +1,9 @@
 { lib }:
 
 rec {
-  version = "1.104.0";
+  version = "1.126.0";
 
-  srcHash = "sha256-rVBnjG+g7OaOQ8LYCurqNC2dYY/Dm4hdocgotc4lADg=";
+  srcHash = "sha256-BoFtuBq28KkU8juzWv0lx63HsDHexxeyq/RfvwIKTzE=";
 
   # submodule dependencies
   # these are fetched so we:
diff --git a/pkgs/development/python-modules/semgrep/update.sh b/pkgs/development/python-modules/semgrep/update.sh
index 914de6c9331f..f8e54c28840f 100755
--- a/pkgs/development/python-modules/semgrep/update.sh
+++ b/pkgs/development/python-modules/semgrep/update.sh
@@ -52,7 +52,7 @@ fetchgithub() {
 fetch_arch() {
   VERSION=$1
   PLATFORM=$2
-  nix-prefetch "{ fetchPypi }:
+  nix-prefetch --extra-experimental-features nix-command --extra-experimental-features flakes "{ fetchPypi }:
 fetchPypi rec {
   pname = \"semgrep\";
   version = \"$VERSION\";
