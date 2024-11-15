From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] switch-to-configuration-ng: express filter_units via set operations
Date: Fri, 15 Nov 2024 21:04:24 +0000
Message-ID: <356281.patch.f71af0d8563e@nixpkgs.nixlore.dev>
In-Reply-To: <356281@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281/commits/f71af0d8563ee7359302ec172cb089e15bead349
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/switch-to-configuration-ng/src/src/main.rs   | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 9ddc72efbad7..b8f9ffda3dca 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -784,15 +784,10 @@ fn path_to_unit_name(bin_path: &Path, path: &str) -> String {
 // Returns a set containing the same contents as the passed in `units`, minus the units in
 // `units_to_filter`.
 fn filter_units(units_to_filter: &HashSet<String>, units: &HashSet<String>) -> HashSet<String> {
-    let mut res = HashSet::new();
-
-    for unit in units {
-        if !units_to_filter.contains(unit) {
-            res.insert(unit.to_string());
-        }
-    }
-
-    res
+    units
+        .difference(units_to_filter)
+        .map(|string| string.to_owned())
+        .collect()
 }
 
 fn unit_is_active<'a>(conn: &LocalConnection, unit: &str) -> Result<bool> {
