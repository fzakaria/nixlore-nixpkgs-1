From: "Denperidge" <denperidge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Tue, 04 Jun 2024 19:29:04 +0000
Message-ID: <317279.patch.25b59bafde97@nixpkgs.nixlore.dev>
In-Reply-To: <317279@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279/commits/25b59bafde974e9908161d386cf780ba5295f58f
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Largely based on @yanganto 's commit
- Tested nix-build -A leftwm-{config,theme}
- Tested ./bin/result/leftwm-{config,theme}
- Added Denperidge (me) to maintainers
- (Temporarily) removed @yanganto from leftwm-{config,theme} maintainers
---
 maintainers/maintainer-list.nix                     |  6 ++++++
 .../leftwm/leftwm-config/default.nix                | 12 ++++++------
 .../window-managers/leftwm/leftwm-theme/default.nix | 13 ++++++++-----
 3 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f9fa8a96e73..14b9fa10c702 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4975,6 +4975,12 @@
     githubId = 62989;
     name = "Demyan Rogozhin";
   };
+  denperidge = {
+    email = "cat@denperidge.com";
+    github = "denperidge";
+    githubId = 27348469;
+    name = "Cat";
+  };
   derchris = {
     email = "derchris@me.com";
     github = "derchrisuk";
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
index 52d3546c4549..67242a969c30 100644
--- a/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
+++ b/pkgs/applications/window-managers/leftwm/leftwm-config/default.nix
@@ -2,18 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "leftwm-config";
-  version = "0.1.0";
+  version = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
 
   src = fetchFromGitHub {
     owner = "leftwm";
     repo = pname;
     rev = version;
-    sha256 = "sha256-hWxyzgWWh6CBxpbbXfd888Q70cCZQ9FESDijOSXtdZA=";
+    sha256 = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
   };
 
-  cargoSha256 = "sha256-NfBteoknxveIGrpSuDe70LLnGvN3nb9gvbVbbwsYD4A=";
-
-  patches = [ ./0001-rm-unstable-is-some-with-feature.patch ];
+  cargoSha256 = "sha256-zHZk7Aa63nJhGI2vhDPwFnjNJ8oy7QJOeBCxV2n7uwg=";
 
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64);
@@ -21,6 +19,8 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/leftwm/leftwm-config";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ yanganto ];
+    maintainers = with maintainers; [
+      denperidge
+    ];
   };
 }
diff --git a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
index d3b42001f629..bf359135cbac 100644
--- a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
+++ b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "leftwm-theme";
-  version = "unstable-2022-12-24";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "leftwm";
     repo = pname;
-    rev = "7f2292f91f31d14a30d49372198c0e7cbe183223";
-    sha256 = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";
+    rev = "v" + version;
+    sha256 = "sha256-JCNpgdV4v0DzRmELAv+UwPAZ7O2V0KI4t8zirhhQshA";
   };
 
-  cargoSha256 = "sha256-3ZwVmyLvDq2z1FEqNuBlEgJLQ9KwcWj/jRlPNCNjCE4=";
+  cargoSha256 = "sha256-wit1rAOH9tIu8SpyXNk0GNuBo17liBw4e+JjPQj+uA4=";
 
   checkFlags = [
     # direct writing /tmp
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
+  OPENSSL_NO_VENDOR = 1;
 
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64);
@@ -30,6 +31,8 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/leftwm/leftwm-theme";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ yanganto ];
+    maintainers = with maintainers; [ 
+      denperidge
+    ];
   };
 }
