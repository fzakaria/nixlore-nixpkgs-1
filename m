From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parallel-full: add missing package metadata
Date: Sun, 14 Apr 2024 12:57:45 +0000
Message-ID: <304018.patch.a1347423d217@nixpkgs.nixlore.dev>
In-Reply-To: <304018@nixpkgs.nixlore.dev>
References: <304018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304018/commits/a1347423d217390ac86cf406350a6d6d867a3575
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/parallel/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/parallel/wrapper.nix b/pkgs/tools/misc/parallel/wrapper.nix
index 6e3dfc67c8d8..b798a1acea22 100644
--- a/pkgs/tools/misc/parallel/wrapper.nix
+++ b/pkgs/tools/misc/parallel/wrapper.nix
@@ -3,8 +3,8 @@
 , willCite ? false }:
 
 symlinkJoin {
-  name = "parallel-full";
-  inherit (parallel) outputs;
+  name = "parallel-full-${parallel.version}";
+  inherit (parallel) pname version meta outputs;
   nativeBuildInputs = [ makeWrapper ];
   paths = [ parallel ];
   postBuild = ''
