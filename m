From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apptainer, singularity: warn abuot argument deprecation
Date: Thu, 25 Apr 2024 07:49:35 +0000
Message-ID: <306730.patch.c3026ac986b6@nixpkgs.nixlore.dev>
In-Reply-To: <306730@nixpkgs.nixlore.dev>
References: <306730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306730/commits/c3026ac986b6b21409a0240dcad4a411dad0d419
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warn when arguments newuidmapPath and newgidmapPath is used.
---
 .../virtualization/singularity/generic.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 684ca5937788..1cac1d4f16c6 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -116,11 +116,15 @@ let
     if ((newuidmapPath == null) && (newgidmapPath == null)) then
       null
     else
-      runCommandLocal "privileged-un-utils" { } ''
-        mkdir -p "$out/bin"
-        ln -s ${lib.escapeShellArg newuidmapPath} "$out/bin/newuidmap"
-        ln -s ${lib.escapeShellArg newgidmapPath} "$out/bin/newgidmap"
-      '';
+      lib.warn
+        "${pname}: arguments newuidmapPath and newgidmapPath is deprecated in favour of systemBinPaths."
+        (
+          runCommandLocal "privileged-un-utils" { } ''
+            mkdir -p "$out/bin"
+            ln -s ${lib.escapeShellArg newuidmapPath} "$out/bin/newuidmap"
+            ln -s ${lib.escapeShellArg newgidmapPath} "$out/bin/newgidmap"
+          ''
+        );
 
   # Backward compatibility for privileged-un-utils.
   # TODO(@ShamrockLee): Remove after Nixpkgs 24.05 branch-off.
