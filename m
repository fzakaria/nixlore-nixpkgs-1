From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dmlive: use new darwin sdk pattern
Date: Wed, 06 Nov 2024 12:59:01 +0000
Message-ID: <354013.patch.ea68825987be@nixpkgs.nixlore.dev>
In-Reply-To: <354013@nixpkgs.nixlore.dev>
References: <354013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354013/commits/ea68825987be8cac5face99ff8caa8665019cb9a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/dmlive/default.nix | 6 +-----
 pkgs/top-level/all-packages.nix            | 5 +----
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
index 5127dba204fc..bd01e1bcc4d2 100644
--- a/pkgs/applications/video/dmlive/default.nix
+++ b/pkgs/applications/video/dmlive/default.nix
@@ -1,12 +1,9 @@
 { lib
-, stdenv
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
 , makeWrapper
 , openssl
-, configd
-, Security
 , mpv
 , ffmpeg
 , nodejs
@@ -28,8 +25,7 @@ rustPlatform.buildRustPackage rec {
   OPENSSL_NO_VENDOR = true;
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ configd Security ];
+  buildInputs = [ openssl ];
 
   postInstall = ''
     wrapProgram "$out/bin/dmlive" --prefix PATH : "${lib.makeBinPath [ mpv ffmpeg nodejs ]}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55b0e0397a14..d838013ae783 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23976,10 +23976,7 @@ with pkgs;
 
   dmarc-metrics-exporter = callPackage ../servers/monitoring/prometheus/dmarc-metrics-exporter { };
 
-  dmlive = callPackage ../applications/video/dmlive {
-    inherit (darwin) configd;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  dmlive = callPackage ../applications/video/dmlive { };
 
   do-agent = callPackage ../servers/monitoring/do-agent { };
 
