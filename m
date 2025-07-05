From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hut: embed version string
Date: Sat, 05 Jul 2025 10:49:16 +0000
Message-ID: <422686.patch.5da18db03b8b@nixpkgs.nixlore.dev>
In-Reply-To: <422686@nixpkgs.nixlore.dev>
References: <422686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422686/commits/5da18db03b8b9a5e618091ddf7b663a45b1642db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e201ee74eeefc4a709d0e169a9eb9b2a71d837df)
---
 pkgs/by-name/hu/hut/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hu/hut/package.nix b/pkgs/by-name/hu/hut/package.nix
index 8193b5dde78f..e1392cb015e1 100644
--- a/pkgs/by-name/hu/hut/package.nix
+++ b/pkgs/by-name/hu/hut/package.nix
@@ -24,6 +24,11 @@ buildGoModule rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  ldflags = [
+    # Recommended in 0.7.0 release notes https://git.sr.ht/~xenrox/hut/refs/v0.7.0
+    "-X main.version=v${version}"
+  ];
+
   postBuild = ''
     make $makeFlags completions doc/hut.1
   '';
