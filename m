From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] gobject-introspection: use runPhase to run a phase manually
Date: Mon, 25 Mar 2024 23:26:35 +0000
Message-ID: <299045.patch.8aca0c39c170@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/8aca0c39c170739ba624e05f41e4061276f84d6b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't assume if a phase is a Bash function or a Bash variable.
---
 pkgs/development/libraries/gobject-introspection/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 53b1a35f8212..af002f533d72 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -41,7 +41,7 @@ then
         dontStrip = true;
         depsTargetTargetPropagated = [ overridenTargetUnwrappedGir ];
         buildCommand = ''
-          eval fixupPhase
+          runPhase fixupPhase
           ${lib.concatMapStrings (output: ''
             mkdir -p ${"$" + "${output}"}
             ${lib.getExe buildPackages.xorg.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
@@ -96,7 +96,7 @@ else
       dontStrip = true;
       depsTargetTargetPropagated = [ overridenTargetUnwrappedGir ];
       buildCommand = ''
-        eval fixupPhase
+        runPhase fixupPhase
         ${lib.concatMapStrings (output: ''
           mkdir -p ${"$" + "${output}"}
           ${lib.getExe buildPackages.xorg.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
