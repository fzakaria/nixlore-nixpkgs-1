From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gpr-project-darwin-rpath-hook.sh: append *Phases with appendToVar
Date: Thu, 31 Oct 2024 20:41:20 +0000
Message-ID: <352709.patch.6f8448a10c9e@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709/commits/6f8448a10c9eaa8df0e1e2cc856927bbe65a1c7e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
