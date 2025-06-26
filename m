From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/hocon: separate includes from the following fields
Date: Thu, 26 Jun 2025 13:36:23 +0000
Message-ID: <420239.patch.935f232934b9@nixpkgs.nixlore.dev>
In-Reply-To: <420239@nixpkgs.nixlore.dev>
References: <420239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420239/commits/935f232934b9453369d86203a30513c346ac7986
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/hocon/src/src/main.rs            | 10 ++++++++--
 .../formats/hocon/test/comprehensive/expected.txt      |  1 +
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
index 2e53f3fd5659..3262be5d4428 100644
--- a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
+++ b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
@@ -210,10 +210,16 @@ impl ToString for HOCONValue {
                 let content = (if includes.is_empty() {
                     items
                 } else {
-                    format!("{}{}", includes, items)
+                    format!("{}\n{}", includes, items)
                 })
                 .split('\n')
-                .map(|s| format!("  {}", s))
+                .map(|s| {
+                    if s.is_empty() {
+                        "".to_string()
+                    } else {
+                        format!("  {}", s)
+                    }
+                })
                 .collect::<Vec<String>>()
                 .join("\n");
 
diff --git a/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt b/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
index ec196be4f686..a9c477ea006c 100644
--- a/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
+++ b/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
@@ -42,6 +42,7 @@
     include required(file("/nix/store/ccnzr53dpipdacxgci3ii3bqacvb5hxm-hocon-test-include.conf"))
     include "/nix/store/ccnzr53dpipdacxgci3ii3bqacvb5hxm-hocon-test-include.conf"
     include url("https://example.com")
+
   }
 }
 
