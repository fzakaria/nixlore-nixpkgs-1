From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woodpecker-cli: add deprecation wrapper
Date: Sat, 10 Feb 2024 18:55:31 +0000
Message-ID: <287842.patch.ee4670a8210d@nixpkgs.nixlore.dev>
In-Reply-To: <287842@nixpkgs.nixlore.dev>
References: <287842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287842/commits/ee4670a8210d326e2de4f38f5cb7e87b24bd2264
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/common.nix    | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 584152223b21..b8fb8b871c64 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -19,6 +19,14 @@ in
     for f in *; do
       if [ "$f" = cli ]; then
         mv -- "$f" "woodpecker"
+        # Issue a warning to the user if they call the deprecated executable
+        cat >woodpecker-cli << EOF
+    #/bin/sh
+    echo 'WARNING: calling `woodpecker-cli` is deprecated, use `woodpecker` instead.' >&2
+    $out/bin/woodpecker "\$@"
+    EOF
+        chmod +x woodpecker-cli
+        patchShebangs woodpecker-cli
       else
         mv -- "$f" "woodpecker-$f"
       fi
