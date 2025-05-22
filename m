From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] devmode: support live build logs
Date: Thu, 22 May 2025 13:19:45 +0000
Message-ID: <409766.patch.14986e657344@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766/commits/14986e65734405b329e04b83dfd031f4b08879da
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index a80bd9bc0349..f0769853f27d 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -25,8 +25,7 @@ let
           }
         </style>
       </head>
-      <body><pre>$1</pre></body>
-      </html>
+      <body/><pre/>building...
       EOF
     '';
   };
@@ -35,17 +34,17 @@ let
     name = "build-and-link";
     runtimeInputs = [ error-page ];
     text = ''
+      error-page
+
       set +e
-      stderr=$(2>&1 nix-build --out-link "''${staging:?}" ${buildArgs})
+      2>&1 nix-build --out-link "''${staging:?}" ${buildArgs} \
+        | tee -a "''${error_page_absolute:?}"
       exit_status=$?
       set -e
 
-      rm -rf "''${serve:?}"
-
       if [ $exit_status -eq 0 ]; then
+        rm -rf "''${serve:?}"
         mv "''${staging:?}" "''${serve:?}"
-      else
-        error-page "$stderr"
       fi
     '';
   };
@@ -95,9 +94,9 @@ writeShellApplication {
 
     export serve="$tmpdir/serve"
     export staging="$tmpdir/staging"
-
     export error_page_absolute="$serve/${open}"
-    error-page "building …"
+
+    error-page
 
     parallel \
       --will-cite \
