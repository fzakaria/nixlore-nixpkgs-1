From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.wrapPython: fix permitUserSite logic
Date: Fri, 29 Nov 2024 19:37:22 +0000
Message-ID: <360204.patch.184848d76b1f@nixpkgs.nixlore.dev>
In-Reply-To: <360204@nixpkgs.nixlore.dev>
References: <360204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360204/commits/184848d76b1f70ee1db1f1927fd08b1185825e4c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the logic for `permitUserSite` is reversed: when it is set to
`false` (the default), it will add the `PYTHONNOUSERSITE=true`, while it
should be opposite. This results in all packages that use Python's wrap
to unnecessary include this environment variable.
---
 pkgs/development/interpreters/python/wrap.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..f1ba513696c5 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -75,7 +75,7 @@ wrapPythonProgramsIn() {
                                     --prefix PATH ':' "$program_PATH"
                                     )
 
-                    if [ -z "$permitUserSite" ]; then
+                    if [ -n "$permitUserSite" ]; then
                         wrap_args+=(--set PYTHONNOUSERSITE "true")
                     fi
 
