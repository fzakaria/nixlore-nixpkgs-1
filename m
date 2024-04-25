From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains: append options from *.vmoptions files
Date: Thu, 25 Apr 2024 05:46:06 +0000
Message-ID: <306712.patch.e6ac2a54b9bb@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712/commits/e6ac2a54b9bb45d425e5aa1d3d96fe8e0ccc2d16
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/linux.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index 8b5f15c8b8fe..33c2af7965e3 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -128,13 +128,11 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
         -e 's|^export ${hiName}_JDK\(.*\)|    export ${hiName}_JDK\1|' \
         "$out/$pname/bin/${loName}.sh"
 
-    sed -i -e '/^export ${hiName}_VM_OPTIONS=/afi' \
-        -e "/^export ${hiName}_VM_OPTIONS=/iVMOPTS_STR=\"\$CONFIG_HOME/*.vmoptions\"\\
-    VMOPTS=\"\$(echo \$VMOPTS_STR)\"\\
-    if [[ -s \"\$VMOPTS\" ]]; then\\
-        export ${hiName}_VM_OPTIONS=\$(cat \"\$VMOPTS\")\\
-    else" \
-        -e 's|^export ${hiName}_VM_OPTIONS\(.*\)|    export ${hiName}_VM_OPTIONS\1|' \
+    sed -i -e '/^export ${hiName}_VM_OPTIONS=/aVMOPTS_PATTERN=\"\$CONFIG_HOME/*.vmoptions\"' \
+           -e '/^export ${hiName}_VM_OPTIONS=/aVMOPTS=\"\$(echo \$VMOPTS_PATTERN)\"' \
+           -e '/^export ${hiName}_VM_OPTIONS=/aif [[ -s \"\$VMOPTS\" ]]; then' \
+           -e '/^export ${hiName}_VM_OPTIONS=/a\ \ \ \ export ${hiName}_VM_OPTIONS=\"''$${hiName}_VM_OPTIONS \$(cat \"\$VMOPTS\")\"' \
+           -e '/^export ${hiName}_VM_OPTIONS=/afi' \
         "$out/$pname/bin/${loName}.sh"
 
     ln -s "$out/$pname/bin/${loName}.sh" $out/bin/$pname
