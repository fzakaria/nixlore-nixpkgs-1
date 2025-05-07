From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyang: 3.7.8 -> 3.12.2
Date: Wed, 07 May 2025 18:00:30 +0000
Message-ID: <404998.patch.4f41f138d72c@nixpkgs.nixlore.dev>
In-Reply-To: <404998@nixpkgs.nixlore.dev>
References: <404998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404998/commits/4f41f138d72c0e43079860d3418ec9508462c02b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyang/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libyang/package.nix b/pkgs/by-name/li/libyang/package.nix
index 93215e51fb84..90cad5b99f1f 100644
--- a/pkgs/by-name/li/libyang/package.nix
+++ b/pkgs/by-name/li/libyang/package.nix
@@ -7,8 +7,9 @@
   cmake,
   pkg-config,
 
-  # run time
+  # dependencies
   pcre2,
+  xxHash,
 
   # update script
   gitUpdater,
@@ -16,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libyang";
-  version = "3.7.8";
+  version = "3.12.2";
 
   src = fetchFromGitHub {
     owner = "CESNET";
     repo = "libyang";
     rev = "v${version}";
-    hash = "sha256-5oJV8gr2rwvSdpX5w3gmIw/LTrWtXVnl6oLr/soNTDk=";
+    hash = "sha256-iHIHXrGAGZ5vYA/pbFmHVVczRtH34lC5IIqyj0SF1r4=";
   };
 
   outputs = [
@@ -35,6 +36,10 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  buildInputs = [
+    xxHash
+  ];
+
   propagatedBuildInputs = [
     pcre2
   ];
