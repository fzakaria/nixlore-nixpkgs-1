From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] _1oom: enable parallel building
Date: Tue, 03 Jun 2025 17:29:25 +0000
Message-ID: <413667.patch.278663212dcc@nixpkgs.nixlore.dev>
In-Reply-To: <413667@nixpkgs.nixlore.dev>
References: <413667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413667/commits/278663212dccc634579470c17bf811b0d8fb1e06
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/_1/_1oom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index 360a4d720bb4..9cbe274038e2 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-w67BjS5CrQviMXOeKNWGR1SzDeJHZrIpY7FDGt86CPA=";
   };
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     allegro
