From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oci-cli: drop nix-support/propagated-build-inputs
Date: Sat, 22 Feb 2025 04:32:32 +0000
Message-ID: <384148.patch.d55ea69caf5a@nixpkgs.nixlore.dev>
In-Reply-To: <384148@nixpkgs.nixlore.dev>
References: <384148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384148/commits/d55ea69caf5a0df617e026a0b3bec018bdc7e8ef
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index b12cf5be165d..eebd13ad60b9 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -63,6 +63,12 @@ py.pkgs.buildPythonApplication rec {
     "terminaltables"
   ];
 
+  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+  # when used in nix-shell.
+  postFixup = ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
+
   postInstall = ''
     cat >oci.zsh <<EOF
     #compdef oci
