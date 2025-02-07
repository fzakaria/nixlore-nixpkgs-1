From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resticprofile: 0.28.0 -> 0.29.1
Date: Fri, 07 Feb 2025 05:33:07 +0000
Message-ID: <379995.patch.4081b09e7af4@nixpkgs.nixlore.dev>
In-Reply-To: <379995@nixpkgs.nixlore.dev>
References: <379995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379995/commits/4081b09e7af48f2c40af054fc4090e6c3100999e
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resticprofile/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
index 5897f00446b4..7ce002647106 100644
--- a/pkgs/by-name/re/resticprofile/package.nix
+++ b/pkgs/by-name/re/resticprofile/package.nix
@@ -11,13 +11,13 @@
 
 buildGo123Module rec {
   pname = "resticprofile";
-  version = "0.28.0";
+  version = "0.29.1";
 
   src = fetchFromGitHub {
     owner = "creativeprojects";
     repo = "resticprofile";
     tag = "v${version}";
-    hash = "sha256-Ab+XesAw/GkNEGwAp1ERUlfDlI9Kxmd0UnS52v+nWIs=";
+    hash = "sha256-6s58rI+YMu6sCV8UsG9GOdF46Br3cMWIUqciVd2d4dY=";
   };
 
   postPatch = ''
@@ -32,9 +32,10 @@ buildGo123Module rec {
 
   '';
 
-  vendorHash = "sha256-LLFdVB4n07Sq/QH1C7rutdpzfhkJvM9lvRg5exyYixM=";
+  vendorHash = "sha256-N39zPGos5EYRXGylsHFSjJ4EcQ9jahBOGV8xn7fF7gc=";
 
   ldflags = [
+    "-X main.version=${version}"
     "-X main.commit=${src.rev}"
     "-X main.date=unknown"
     "-X main.builtBy=nixpkgs"
