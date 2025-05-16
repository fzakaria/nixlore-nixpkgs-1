From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/tauri: move wrapGAppsHook4 to only be included in linux builds
Date: Fri, 16 May 2025 05:27:04 +0000
Message-ID: <407529.patch.bedc1f26c351@nixpkgs.nixlore.dev>
In-Reply-To: <407529@nixpkgs.nixlore.dev>
References: <407529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407529/commits/bedc1f26c3513dc04215af272f16facc353d8176
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/tauri.section.md | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
index 8382d8c27316..2908f5ff24f2 100644
--- a/doc/hooks/tauri.section.md
+++ b/doc/hooks/tauri.section.md
@@ -35,18 +35,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "...";
   };
 
-  nativeBuildInputs = [
-    # Pull in our main hook
-    cargo-tauri.hook
-
-    # Setup npm
-    nodejs
-    npmHooks.npmConfigHook
-
-    # Make sure we can find our libraries
-    pkg-config
-    wrapGAppsHook4
-  ];
+  nativeBuildInputs =
+    [
+      # Pull in our main hook
+      cargo-tauri.hook
+
+      # Setup npm
+      nodejs
+      npmHooks.npmConfigHook
+
+      # Make sure we can find our libraries
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook4
+    ];
 
   buildInputs =
     [ openssl ]
