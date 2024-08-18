From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] premake: support structuredAttrs in setup hook
Date: Sun, 18 Aug 2024 19:14:59 +0000
Message-ID: <335666.patch.bc0468d6edfc@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666/commits/bc0468d6edfc769aefca04f0dd0ec953619ae2d9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested gmad with and without __structuredAttrs.

Building it succeeded on master with structuredAttrs, but the log output
showed that the configure flags were not passed correctly previously.
---
 pkgs/development/tools/misc/premake/setup-hook.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/premake/setup-hook.sh b/pkgs/development/tools/misc/premake/setup-hook.sh
index 6e65e9e8c73f..d89229f8a786 100644
--- a/pkgs/development/tools/misc/premake/setup-hook.sh
+++ b/pkgs/development/tools/misc/premake/setup-hook.sh
@@ -3,9 +3,8 @@ premakeConfigurePhase() {
 
     local flagsArray=(
         ${premakefile:+--file=$premakefile}
-        $premakeFlags ${premakeFlagsArray[@]}
-        ${premakeBackend:-gmake}
     )
+    concatTo flagsArray premakeFlags premakeFlagsArray premakeBackend=gmake
 
     echoCmd 'configure flags' "${flagsArray[@]}"
 
