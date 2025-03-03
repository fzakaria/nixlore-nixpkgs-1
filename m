From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_temporal:_1.26.2_=E2=86=92_1.27.1?=
Date: Mon, 03 Mar 2025 14:33:33 +0000
Message-ID: <386740.patch.fbfda3bcd852@nixpkgs.nixlore.dev>
In-Reply-To: <386740@nixpkgs.nixlore.dev>
References: <386740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386740/commits/fbfda3bcd852e94b73f3bfb5be9b1dd7ba299c59
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal/package.nix b/pkgs/by-name/te/temporal/package.nix
index fcc38407a9d5..9f046d3b811b 100644
--- a/pkgs/by-name/te/temporal/package.nix
+++ b/pkgs/by-name/te/temporal/package.nix
@@ -2,21 +2,22 @@
 
 buildGoModule rec {
   pname = "temporal";
-  version = "1.26.2";
+  version = "1.27.1";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "temporal";
     rev = "v${version}";
-    hash = "sha256-tyMR0LpZDa1QbSe/Ba8fBhtRc8ZI+gwayfi7ZKDa8gI=";
+    hash = "sha256-hQs2rSTbNqknQ/N0mZ8BxeKQn2Pm9Yt/5eKGB2Kc+ME=";
   };
 
-  vendorHash = "sha256-Ljx0LocoowYwqy7MIumGnOcUwxpy+EY5rdTEehIq8Yo=";
+  vendorHash = "sha256-kasKs692fHojyCLsSdho5LWej11Asu8JJb61rbg1k2k=";
 
   excludedPackages = [ "./build" ];
 
   env.CGO_ENABLED = 0;
 
+  tags = [ "test_dep" ];
   ldflags = [ "-s" "-w" ];
 
   # There too many integration tests.
