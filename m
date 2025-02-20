From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] testers.testBuildFailure': use more strict bash for checks
Date: Thu, 20 Feb 2025 00:10:19 +0000
Message-ID: <383516.patch.5d541923d283@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/5d541923d28301a568d97812dbfda9a0f2cbdbf5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index ec3ddae2e29a..83c85c3a9f7d 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -41,6 +41,8 @@
       mkBuildCommand =
         script:
         ''
+          set -euo pipefail
+
           if [[ -n ''${expectedBuilderExitCode:-} ]]; then
             nixLog "checking original builder exit code"
             builderExitCode=$(<"$failed/testBuildFailure.exit")
