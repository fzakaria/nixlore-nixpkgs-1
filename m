From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] testers.testBuildFailure': create local bindings for loop variables to prevent lexical scoping mistakes
Date: Thu, 20 Feb 2025 00:10:30 +0000
Message-ID: <383516.patch.2dac11821fcd@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/2dac11821fcdd30403af2c7c627ff793ae5db631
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
