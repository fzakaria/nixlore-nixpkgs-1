From: "Samuel Shuert" <me@thecoded.prof>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.trivial.importTOML: add example
Date: Fri, 07 Jun 2024 21:33:44 +0000
Message-ID: <318102.patch.64f0f7a448ae@nixpkgs.nixlore.dev>
In-Reply-To: <318102@nixpkgs.nixlore.dev>
References: <318102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318102/commits/64f0f7a448ae743b7393a150bdc47553ea75b66c
X-GitHub-Login: TheCodedProf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friend came to me with misunderstanding of how this function works.
After discussion we came to the conclusion having an example would have
prevented this.
---
 lib/trivial.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index dee7eca9699a..f4a8f0d9bec5 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -642,6 +642,35 @@ in {
   /**
     Reads a TOML file.
 
+    # Examples
+    :::{.example}
+    ## `lib.trivial.importTOML` usage example
+
+    example.toml
+    ```toml
+    title = "TOML Example"
+
+    [hello]
+    world = "foo"
+
+    [hello.bar]
+    foobar = true
+    ```
+
+    ```nix
+    importTOML ./example.toml
+    => {
+      title = "TOML Example";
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
 
