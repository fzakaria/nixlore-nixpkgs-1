From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] weblate: cleanup gettext change
Date: Sat, 15 Feb 2025 15:27:49 +0000
Message-ID: <382341.patch.c559ae7ea43c@nixpkgs.nixlore.dev>
In-Reply-To: <382341@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341/commits/c559ae7ea43cc1f2314829db9ede94a2155487ae
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 730456373768..050e34c97f38 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -48,7 +48,7 @@ python.pkgs.buildPythonApplication rec {
     ./cache.lock.patch
   ];
 
-  build-system = [ gettext ] ++ (with python.pkgs; [ setuptools ]);
+  build-system = with python.pkgs; [ setuptools ];
 
   nativeBuildInputs = [ gettext ];
 
