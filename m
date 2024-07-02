From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] erosmb: fix do-test specification
Date: Tue, 02 Jul 2024 19:13:06 +0000
Message-ID: <324124.patch.073c16271c3a@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124/commits/073c16271c3a338e5734354f577f39fbf158d369
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous implementation of buildPythonApplication, the
doInstallCheck attribute was always specified by the doCheck argument.
as `doCheck = false` was specified by this package, there's no effect to
specify `doInstallCheck = true`, and the `installCheckPhase` specified
doesn't get executed during build.

After buildPythonApplication takes `doInstallCheck` directly,
`doInstallCheck = true` starts to take effect. The `doCheck` argument,
as an alias to `doInstallCheck`, lost its effect when `doInstallCheck`
is presented.

The setuphookCheckPhase are still supressed due to the fact that
installCheckPhase is specified non-empty.
---
 pkgs/by-name/er/erosmb/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/erosmb/package.nix b/pkgs/by-name/er/erosmb/package.nix
index 03a4f63eeb0d..0470334e9b38 100644
--- a/pkgs/by-name/er/erosmb/package.nix
+++ b/pkgs/by-name/er/erosmb/package.nix
@@ -28,11 +28,9 @@ python3.pkgs.buildPythonApplication rec {
     six
   ];
 
-  # Project has no tests
-  doCheck = false;
-
   doInstallCheck = true;
 
+  # Project has no tests
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/erosmb --help
