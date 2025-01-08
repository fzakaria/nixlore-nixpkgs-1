From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] npmHooks.npmInstallHook: inherit nodejs when evaluating nodejsInstallExecutables
Date: Wed, 08 Jan 2025 10:25:05 +0000
Message-ID: <372092.patch.0fc94b12c7f1@nixpkgs.nixlore.dev>
In-Reply-To: <372092@nixpkgs.nixlore.dev>
References: <372092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372092/commits/0fc94b12c7f1c5680dc0e1e57488a03a3d31c9b2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, using the following:

```
buildNpmPackage' = buildNpmPackage.override {
  nodejs = nodejs_20;
};
```

Doesn't override the nodejs version used by the `npmInstallHook`, that
is actually used as the nodejs executable of the wrapper created by
`makeWrapper` in the default `installPhase`.
---
 pkgs/build-support/node/build-npm-package/hooks/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index f7cb4aded0e2..54c9fd2a561b 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -40,7 +40,9 @@
       installShellFiles
       makeWrapper
       nodejsInstallManuals
-      nodejsInstallExecutables
+      (nodejsInstallExecutables.override {
+        inherit nodejs;
+      })
     ];
     substitutions = {
       jq = "${jq}/bin/jq";
