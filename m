From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: use --subst-var-by
Date: Thu, 28 Mar 2024 00:37:24 +0000
Message-ID: <299617.patch.95f00b24527f@nixpkgs.nixlore.dev>
In-Reply-To: <299617@nixpkgs.nixlore.dev>
References: <299617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299617/commits/95f00b24527f462845b202f7cf1f8dff0c9e6c31
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 5f51bb53ad7f..2978ecd05b86 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -72,18 +72,15 @@ let
     cp -r --no-preserve=all $inputs/* .
 
     substituteInPlace ./manual.md \
-      --replace '@NIXOS_VERSION@' "${version}"
+      --subst-var-by NIXOS_VERSION "${version}"
     substituteInPlace ./configuration/configuration.md \
-      --replace \
-          '@MODULE_CHAPTERS@' \
-          ${lib.escapeShellArg (lib.concatMapStringsSep "\n" (p: "${p.value}") config.meta.doc)}
+      --subst-var-by MODULE_CHAPTERS \
+        ${lib.escapeShellArg (lib.concatMapStringsSep "\n" (p: "${p.value}") config.meta.doc)}
     substituteInPlace ./nixos-options.md \
-      --replace \
-        '@NIXOS_OPTIONS_JSON@' \
+      --subst-var-by NIXOS_OPTIONS_JSON \
         ${optionsDoc.optionsJSON}/${common.outputPath}/options.json
     substituteInPlace ./development/writing-nixos-tests.section.md \
-      --replace \
-        '@NIXOS_TEST_OPTIONS_JSON@' \
+      --subst-var-by NIXOS_TEST_OPTIONS_JSON \
         ${testOptionsDoc.optionsJSON}/${common.outputPath}/options.json
     sed -e '/@PYTHON_MACHINE_METHODS@/ {' -e 'r ${testDriverMachineDocstrings}/machine-methods.md' -e 'd' -e '}' \
       -i ./development/writing-nixos-tests.section.md
