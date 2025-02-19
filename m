From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] testers.testBuildFailure': create local bindings for loop variables to prevent lexical scoping mistakes
Date: Wed, 19 Feb 2025 23:57:44 +0000
Message-ID: <383511.patch.9e422e63caff@nixpkgs.nixlore.dev>
In-Reply-To: <383511@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511/commits/9e422e63caff1774d6d71a986e4d1ca846ef7367
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/testers/testBuildFailurePrime/build-command.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/testers/testBuildFailurePrime/build-command.sh b/pkgs/build-support/testers/testBuildFailurePrime/build-command.sh
index f4747ff3f76c..e11bd8a95f55 100644
--- a/pkgs/build-support/testers/testBuildFailurePrime/build-command.sh
+++ b/pkgs/build-support/testers/testBuildFailurePrime/build-command.sh
@@ -23,6 +23,7 @@ testBuilderLogEntries() {
   nixLog "checking original builder log"
   local -r builderLogEntries="$(<"${failed:?}/testBuildFailure.log")"
   local -i shouldExit=0
+  local expectedBuilderLogEntry
   for expectedBuilderLogEntry in "${expectedBuilderLogEntries[@]}"; do
     if [[ ${builderLogEntries} == *"$expectedBuilderLogEntry"* ]]; then
       nixLog "original builder log contains ${expectedBuilderLogEntry@Q}"
