From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] convert-to-import-cargo-lock: remove unused variable warning by using `HashMap::contains_key`
Date: Sun, 14 Jul 2024 05:44:13 +0000
Message-ID: <327018.patch.6c395f9e45e7@nixpkgs.nixlore.dev>
In-Reply-To: <327018@nixpkgs.nixlore.dev>
References: <327018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327018/commits/6c395f9e45e77d582d803c2c684c5591bb2592f6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/convert-to-import-cargo-lock/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
index 6eb6768d14e9..79c4c148c92e 100644
--- a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
+++ b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
@@ -113,7 +113,7 @@ fn convert(attr: &str, hashes: &mut HashMap<String, String>) -> anyhow::Result<(
             .split_once('+')
             .expect("dependency should have well-formed source url");
 
-        if let Some(hash) = hashes.get(original_url) {
+        if hashes.contains_key(original_url) {
             continue;
         }
 
