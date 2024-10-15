From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svix-server: 1.30.0 -> 1.38.0
Date: Tue, 15 Oct 2024 16:33:43 +0000
Message-ID: <348824.patch.5e98b259ca44@nixpkgs.nixlore.dev>
In-Reply-To: <348824@nixpkgs.nixlore.dev>
References: <348824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348824/commits/5e98b259ca44be14710a8a7301b497bfe485b818
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svix-server/Cargo.lock  | 20 +++++++++++++++++++-
 pkgs/by-name/sv/svix-server/package.nix |  4 ++--
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svix-server/Cargo.lock b/pkgs/by-name/sv/svix-server/Cargo.lock
index 4363c3ef350f..02b7c8802205 100644
--- a/pkgs/by-name/sv/svix-server/Cargo.lock
+++ b/pkgs/by-name/sv/svix-server/Cargo.lock
@@ -2100,6 +2100,23 @@ dependencies = [
  "tower-layer",
 ]
 
+[[package]]
+name = "hyper-proxy"
+version = "0.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ca815a891b24fdfb243fa3239c86154392b0953ee584aa1a2a1f66d20cbe75cc"
+dependencies = [
+ "bytes",
+ "futures",
+ "headers",
+ "http 0.2.12",
+ "hyper 0.14.28",
+ "openssl",
+ "tokio",
+ "tokio-openssl",
+ "tower-service",
+]
+
 [[package]]
 name = "hyper-rustls"
 version = "0.24.2"
@@ -4830,7 +4847,7 @@ dependencies = [
 
 [[package]]
 name = "svix-server"
-version = "1.30.0"
+version = "1.38.0"
 dependencies = [
  "aide",
  "anyhow",
@@ -4857,6 +4874,7 @@ dependencies = [
  "http 0.2.12",
  "hyper 0.14.28",
  "hyper-openssl",
+ "hyper-proxy",
  "hyper-socks2",
  "indexmap 1.9.3",
  "ipnet",
diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index 655214744904..6b9dfe2f1315 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -3,13 +3,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "svix-server";
-  version = "1.30.0";
+  version = "1.38.0";
 
   src = fetchFromGitHub {
     owner = "svix";
     repo = "svix-webhooks";
     rev = "v${version}";
-    hash = "sha256-W5oLN0rMG2c8h05sIEOf4h95SQrFrs/7vLpsHH91sIA=";
+    hash = "sha256-gi6Jm0tf1lP10UYpouCleN32K71upYOudxjOoRgsGLg=";
   };
 
   sourceRoot = "${src.name}/server";
