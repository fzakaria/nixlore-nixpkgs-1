From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gonic: fix tests in darwin sandbox
Date: Mon, 30 Sep 2024 21:49:37 +0000
Message-ID: <345600.patch.ecf486145ff0@nixpkgs.nixlore.dev>
In-Reply-To: <345600@nixpkgs.nixlore.dev>
References: <345600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345600/commits/ecf486145ff0dd2ae9c8915ffcb2d2a94a55185d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gonic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
index d23e130375de..a0ec78a5b36a 100644
--- a/pkgs/servers/gonic/default.nix
+++ b/pkgs/servers/gonic/default.nix
@@ -50,6 +50,9 @@ buildGoModule rec {
     tests.gonic = nixosTests.gonic;
   };
 
+  # tests require it
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/sentriz/gonic";
     description = "Music streaming server / subsonic server API implementation";
