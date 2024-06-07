From: "Samuel Shuert" <me@thecoded.prof>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.trivial.importJSON: add example
Date: Fri, 07 Jun 2024 21:33:45 +0000
Message-ID: <318102.patch.cfc6c9b6e433@nixpkgs.nixlore.dev>
In-Reply-To: <318102@nixpkgs.nixlore.dev>
References: <318102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318102/commits/cfc6c9b6e433009a3f5c0a4c9cab526e09bd760a
X-GitHub-Login: TheCodedProf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add parity with importTOML.
---
 lib/trivial.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index f4a8f0d9bec5..3284e3dbe483 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -623,6 +623,37 @@ in {
   /**
     Reads a JSON file.
 
+    # Examples
+    :::{.example}
+    ## `lib.trivial.importJSON` usage example
+
+    example.json
+    ```json
+    {
+      "title": "Example JSON",
+      "hello": {
+        "world": "foo",
+        "bar": {
+          "foobar": true
+        }
+      }
+    }
+    ```
+
+    ```nix
+    importJSON ./example.json
+    => {
+      title = "Example JSON";
+      hello = {
+        world = "foo";
+        bar = {
+          foobar = true;
+        };
+      };
+    }
+    ```
+
+    :::
 
     # Inputs
 
