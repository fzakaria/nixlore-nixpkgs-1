From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos/gotosocial tests
Date: Tue, 05 Nov 2024 19:56:49 +0000
Message-ID: <353896.c2458040935@nixpkgs.nixlore.dev>
In-Reply-To: <353896@nixpkgs.nixlore.dev>
References: <353896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353896#issuecomment-2458040935
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue might be something in upstream gotosocial (need to confirm). With the latest nixos-unstable, the existing tests pass when rolling back to gotosocial 0.16.0 (and building with Golang 1.22). Going to go through the gotosocial changelog and see if anything jumps out, or if something else is going on.

From latest nixos-unstable, tests pass with the last version, but not latest version:

```
diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index ef7646e9dd4a..aae1241660d3 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -2,28 +2,28 @@
   lib,
   fetchurl,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo122Module,
   nixosTests,
 }:
 let
   owner = "superseriousbusiness";
   repo = "gotosocial";

-  version = "0.17.0";
+  version = "0.16.0";

   web-assets = fetchurl {
     url = "https://github.com/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
-    hash = "sha256-ASqPIf98qdnkh3j72ifQN3mWnzNCTRcUegmrStvQ08Q=";
+    hash = "sha256-aZQpd5KvoZvXEMVzGbWrtGsc+P1JStjZ6U5mX6q7Vb0=";
   };
 in
-buildGoModule rec {
+buildGo122Module rec {
   inherit version;
   pname = repo;

   src = fetchFromGitHub {
     inherit owner repo;
     rev = "refs/tags/v${version}";
-    hash = "sha256-uyqP3zhjcXKejGFAwZoTn2kY8IpX0QAAXNzb1VG6ve8=";
+    hash = "sha256-QoG09+jmq5e5vxDVtkhY35098W/9B1HsYTuUnz43LV4=";
   };

   vendorHash = null;
```
