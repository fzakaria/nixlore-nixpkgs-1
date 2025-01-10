From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gpr-project-darwin-rpath-hook.sh: append *Phases with appendToVar
Date: Fri, 10 Jan 2025 15:45:55 +0000
Message-ID: <372688.patch.d225514dc765@nixpkgs.nixlore.dev>
In-Reply-To: <372688@nixpkgs.nixlore.dev>
References: <372688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372688/commits/d225514dc7654ce94cd5c659811dc954542b5281
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f8448a10c9eaa8df0e1e2cc856927bbe65a1c7e)
---
 .../ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh b/pkgs/development/ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh
index 73be2eb5960a..d20895fd12ba 100644
--- a/pkgs/development/ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh
+++ b/pkgs/development/ada-modules/gprbuild/gpr-project-darwin-rpath-hook.sh
@@ -7,4 +7,4 @@ fixGprProjectDarwinRpath() {
     done
 }
 
-preFixupPhases+=" fixGprProjectDarwinRpath"
+appendToVar preFixupPhases fixGprProjectDarwinRpath
