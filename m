From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd: 3.5.16 -> 3.5.19
Date: Tue, 18 Mar 2025 14:57:23 +0000
Message-ID: <390981.patch.8c3af1b67166@nixpkgs.nixlore.dev>
In-Reply-To: <390981@nixpkgs.nixlore.dev>
References: <390981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390981/commits/8c3af1b67166056d33dece63f595fc947b7c82a4
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.5/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/etcd/3.5/default.nix b/pkgs/servers/etcd/3.5/default.nix
index aee1cc8892c8..5fdd4a33382c 100644
--- a/pkgs/servers/etcd/3.5/default.nix
+++ b/pkgs/servers/etcd/3.5/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo123Module,
   fetchFromGitHub,
   symlinkJoin,
   nixosTests,
@@ -8,11 +8,11 @@
 }:
 
 let
-  version = "3.5.16";
-  etcdSrcHash = "sha256-Y70wWwd+ErRyw6n/8FXNxWM2xcQgJGfnXytdfanfzF8=";
-  etcdServerVendorHash = "sha256-nKwaB2zcrjDArjaOnvGFQndlB0HiOaKH4rY2VsQzfOc=";
-  etcdUtlVendorHash = "sha256-i6EQSMyH89DJItC2n8lEinqJyZ0ACruH/nRSRIGETCk=";
-  etcdCtlVendorHash = "sha256-xEySxidbBpfycKKTg+l5WExnZjhqg2mXbnLueUZOVKc=";
+  version = "3.5.19";
+  etcdSrcHash = "sha256-UulUIjl4HS1UHJnlamhtgVqzyH+UroCQ9zarxO5Hp6M=";
+  etcdServerVendorHash = "sha256-0AXw44BpMlDQMML4HFQwdORetNrAZHlN2QG9aZwq5Ks=";
+  etcdUtlVendorHash = "sha256-RZEsk79wQJnv/8W7tVCehNsqK2awkycd6gV/4OwqdFM=";
+  etcdCtlVendorHash = "sha256-RESLrpgsWQV1Fm0vkQedlDowo+yWS4KipiwIcsCB34Y=";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
@@ -33,7 +33,7 @@ let
     platforms = platforms.darwin ++ platforms.linux;
   };
 
-  etcdserver = buildGoModule {
+  etcdserver = buildGo123Module {
     pname = "etcdserver";
 
     inherit
@@ -58,7 +58,7 @@ let
     ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
   };
 
-  etcdutl = buildGoModule rec {
+  etcdutl = buildGo123Module rec {
     pname = "etcdutl";
 
     inherit
@@ -73,7 +73,7 @@ let
     modRoot = "./etcdutl";
   };
 
-  etcdctl = buildGoModule rec {
+  etcdctl = buildGo123Module rec {
     pname = "etcdctl";
 
     inherit
