From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Docs: add doc-comment to generate of writers.writeJSON
Date: Tue, 31 Dec 2024 21:07:06 +0000
Message-ID: <369781.patch.4aa4c2b1fbb3@nixpkgs.nixlore.dev>
In-Reply-To: <369781@nixpkgs.nixlore.dev>
References: <369781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369781/commits/4aa4c2b1fbb3acefb0bb846cb9ec6a449b328728
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 5bf51a7e6fe6..7a0430b442ac 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -65,6 +65,23 @@ rec {
       };
     in valueType;
 
+    /**
+      Writes a JSON file from a nix value.
+
+      # Inputs
+
+      `name` (string)
+      : The name of the file to write.
+
+      `value` (any)
+      : The value to write to the file. Must be JSON-serializable.
+
+      # Example
+
+      ```nix
+      writeJSON "data.json" { hello = "world"; }
+      ```
+    */
     generate = name: value: pkgs.callPackage ({ runCommand, jq }: runCommand name {
       nativeBuildInputs = [ jq ];
       value = builtins.toJSON value;
