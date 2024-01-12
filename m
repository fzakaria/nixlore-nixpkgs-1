From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] writeShellApplication: Add `bashOptions` argument
Date: Fri, 12 Jan 2024 21:48:03 +0000
Message-ID: <280592.patch.ac20bcf44925@nixpkgs.nixlore.dev>
In-Reply-To: <280592@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592/commits/ac20bcf44925e7d290bf2f3135bd234ad6bc1bf7
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 9643c9ba048e..a8a07f6d071e 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -272,6 +272,7 @@ rec {
     , meta ? { }
     , checkPhase ? null
     , excludeShellChecks ? [ ]
+    , bashOptions ? [ "errexit" "nounset" "pipefail" ]
     }:
     writeTextFile {
       inherit name meta;
@@ -281,9 +282,7 @@ rec {
       preferLocalBuild = false;
       text = ''
         #!${runtimeShell}
-        set -o errexit
-        set -o nounset
-        set -o pipefail
+        ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
       '' + lib.optionalString (runtimeInputs != [ ]) ''
 
         export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
