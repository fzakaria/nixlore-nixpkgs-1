From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusternet: downgrade go version to fix build
Date: Sat, 03 May 2025 06:13:29 +0000
Message-ID: <403828.patch.40ffa62369b5@nixpkgs.nixlore.dev>
In-Reply-To: <403828@nixpkgs.nixlore.dev>
References: <403828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403828/commits/40ffa62369b5c1db4d1de8739527a21386b1121c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using latest go makes following error

```
panic: inlined function github.com/clusternet/clusternet/pkg/hub/apiserver/shadow.(*crdHandler).addStorage.func9.1 missing func info
```

It might be fixed in 0.18.1 or later
https://github.com/clusternet/clusternet/commit/efe828062e141e8842d06046f3f610624772319f
---
 pkgs/by-name/cl/clusternet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clusternet/package.nix b/pkgs/by-name/cl/clusternet/package.nix
index 02e0648ee688..042177ed5366 100644
--- a/pkgs/by-name/cl/clusternet/package.nix
+++ b/pkgs/by-name/cl/clusternet/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo123Module,
 }:
 
-buildGoModule rec {
+buildGo123Module rec {
   pname = "clusternet";
   version = "0.17.3";
 
