From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] mercurial: Use genericBuild to run specific phases manually
Date: Mon, 25 Mar 2024 23:26:27 +0000
Message-ID: <299045.patch.0e51176103e4@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/0e51176103e4982acb3613976639a3e079749c35
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical tools from $stdenv/setup. Don't assume if a phase is a
Bash function or a Bash variable.
---
 pkgs/applications/version-management/mercurial/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 19ba699abef4..a110f33944d3 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -137,9 +137,8 @@ let
   } ''
     addToSearchPathWithCustomDelimiter : PYTHONPATH "${mercurial}/${python.sitePackages}"
 
-    unpackPhase
-    cd "$sourceRoot"
-    patchPhase
+    # Run unpackPhase and patchPhase
+    phases="''${prePhases[*]-} unpackPhase patchPhase" genericBuild
 
     cat << EOF > tests/blacklists/nix
     # tests enforcing "/usr/bin/env" shebangs, which are patched for nix
