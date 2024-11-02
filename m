From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] go-chromecast: fix build
Date: Sat, 02 Nov 2024 01:22:53 +0000
Message-ID: <353037.patch.f23fe574f8a1@nixpkgs.nixlore.dev>
In-Reply-To: <353037@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037/commits/f23fe574f8a19aad50e633b275c6a6ef945787c6
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"go test" fails with go 1.23 use buildGo122Module for now.
---
 pkgs/applications/video/go-chromecast/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
index f038471f9fad..0c00eb04380e 100644
--- a/pkgs/applications/video/go-chromecast/default.nix
+++ b/pkgs/applications/video/go-chromecast/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo122Module,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+# "go test" fails with go 1.23
+buildGo122Module rec {
   pname = "go-chromecast";
   version = "0.3.1";
 
