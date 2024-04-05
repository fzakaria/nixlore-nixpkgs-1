From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio: split API documentation to separate 'devdoc' output
Date: Fri, 05 Apr 2024 11:34:32 +0000
Message-ID: <301816.patch.2219d28b2a57@nixpkgs.nixlore.dev>
In-Reply-To: <301816@nixpkgs.nixlore.dev>
References: <301816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301816/commits/2219d28b2a577ce3e799b92e9f26458b86df230b
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index e477850671ed..95bb56b0beee 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -263,8 +263,15 @@ let
     };
     alpha = demo // {
 
+      outputs = [ "out" "devdoc" ];
       installPhase = demo.installPhase + ''
-        cp -a doc-html $out/share/factorio
+        mkdir -p $devdoc/share/doc
+        cp -a doc-html $devdoc/share/doc/factorio
+      '';
+
+      postFixup = ''
+        # postInstall itself is insufficient _multioutDocs hook in preFixup moves this to $doc output instead.
+        moveToOutput "share/doc" "$devdoc"
       '';
     };
   };
