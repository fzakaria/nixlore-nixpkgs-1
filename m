From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-switch-ng: run cargo clippy --fix
Date: Mon, 09 Sep 2024 16:05:17 +0000
Message-ID: <340803.patch.163c2d6b5edd@nixpkgs.nixlore.dev>
In-Reply-To: <340803@nixpkgs.nixlore.dev>
References: <340803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340803/commits/163c2d6b5edd1065843f3e702da11b212f360596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/src/main.rs                           | 71 +++++++------------
 1 file changed, 26 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 802b5e64f101..00cb71f484ea 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -98,9 +98,9 @@ impl std::str::FromStr for Action {
     }
 }
 
-impl Into<&'static str> for &Action {
-    fn into(self) -> &'static str {
-        match self {
+impl From<&Action> for &'static str {
+    fn from(val: &Action) -> Self {
+        match val {
             Action::Switch => "switch",
             Action::Boot => "boot",
             Action::Test => "test",
@@ -119,7 +119,6 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
     Ok(std::fs::read_to_string("/etc/os-release")
         .context("Failed to read /etc/os-release")?
         .lines()
-        .into_iter()
         .fold(HashMap::new(), |mut acc, line| {
             if let Some((k, v)) = line.split_once('=') {
                 acc.insert(k.to_string(), v.to_string());
@@ -165,8 +164,8 @@ struct UnitState {
 
 // Asks the currently running systemd instance via dbus which units are active. Returns a hash
 // where the key is the name of each unit and the value a hash of load, state, substate.
-fn get_active_units<'a>(
-    systemd_manager: &Proxy<'a, &LocalConnection>,
+fn get_active_units(
+    systemd_manager: &Proxy<'_, &LocalConnection>,
 ) -> Result<HashMap<String, UnitState>> {
     let units = systemd_manager
         .list_units_by_patterns(Vec::new(), Vec::new())
@@ -187,7 +186,7 @@ fn get_active_units<'a>(
                 _job_type,
                 _job_path,
             )| {
-                if following == "" && active_state != "inactive" {
+                if following.is_empty() && active_state != "inactive" {
                     Some((id, active_state, sub_state))
                 } else {
                     None
@@ -592,7 +591,6 @@ fn handle_modified_unit(
                         sockets
                             .join(" ")
                             .split_whitespace()
-                            .into_iter()
                             .map(String::from)
                             .collect()
                     } else {
@@ -687,7 +685,6 @@ fn unrecord_unit(p: impl AsRef<Path>, unit: &str) {
             {
                 contents
                     .lines()
-                    .into_iter()
                     .filter(|line| line != &unit)
                     .for_each(|line| _ = writeln!(&mut f, "{line}"))
             }
@@ -700,7 +697,6 @@ fn map_from_list_file(p: impl AsRef<Path>) -> HashMap<String, ()> {
         .unwrap_or_default()
         .lines()
         .filter(|line| !line.is_empty())
-        .into_iter()
         .fold(HashMap::new(), |mut acc, line| {
             acc.insert(line.to_string(), ());
             acc
@@ -847,11 +843,11 @@ impl std::fmt::Display for Job {
     }
 }
 
-fn new_dbus_proxies<'a>(
-    conn: &'a LocalConnection,
+fn new_dbus_proxies(
+    conn: &LocalConnection,
 ) -> (
-    Proxy<'a, &'a LocalConnection>,
-    Proxy<'a, &'a LocalConnection>,
+    Proxy<'_, &LocalConnection>,
+    Proxy<'_, &LocalConnection>,
 ) {
     (
         conn.with_proxy(
@@ -1136,8 +1132,8 @@ won't take effect until you reboot the system.
         .context("Invalid regex for matching systemd unit names")?;
 
     for (unit, unit_state) in &current_active_units {
-        let current_unit_file = Path::new("/etc/systemd/system").join(&unit);
-        let new_unit_file = toplevel.join("etc/systemd/system").join(&unit);
+        let current_unit_file = Path::new("/etc/systemd/system").join(unit);
+        let new_unit_file = toplevel.join("etc/systemd/system").join(unit);
 
         let mut base_unit = unit.clone();
         let mut current_base_unit_file = current_unit_file.clone();
@@ -1145,7 +1141,7 @@ won't take effect until you reboot the system.
 
         // Detect template instances
         if let Some((Some(template_name), Some(template_instance))) =
-            template_unit_re.captures(&unit).map(|captures| {
+            template_unit_re.captures(unit).map(|captures| {
                 (
                     captures.get(1).map(|c| c.as_str()),
                     captures.get(2).map(|c| c.as_str()),
@@ -1189,8 +1185,7 @@ won't take effect until you reboot the system.
                 if !matches!(
                     unit.as_str(),
                     "suspend.target" | "hibernate.target" | "hybrid-sleep.target"
-                ) {
-                    if !(parse_systemd_bool(
+                ) && !(parse_systemd_bool(
                         Some(&new_unit_info),
                         "Unit",
                         "RefuseManualStart",
@@ -1201,12 +1196,11 @@ won't take effect until you reboot the system.
                         "X-OnlyManualStart",
                         false,
                     )) {
-                        units_to_start.insert(unit.to_string(), ());
-                        record_unit(START_LIST_FILE, unit);
-                        // Don't spam the user with target units that always get started.
-                        if std::env::var("STC_DISPLAY_ALL_UNITS").as_deref() != Ok("1") {
-                            units_to_filter.insert(unit.to_string(), ());
-                        }
+                    units_to_start.insert(unit.to_string(), ());
+                    record_unit(START_LIST_FILE, unit);
+                    // Don't spam the user with target units that always get started.
+                    if std::env::var("STC_DISPLAY_ALL_UNITS").as_deref() != Ok("1") {
+                        units_to_filter.insert(unit.to_string(), ());
                     }
                 }
 
@@ -1233,7 +1227,7 @@ won't take effect until you reboot the system.
                     UnitComparison::UnequalNeedsRestart => {
                         handle_modified_unit(
                             &toplevel,
-                            &unit,
+                            unit,
                             base_name,
                             &new_unit_file,
                             &new_base_unit_file,
@@ -1248,7 +1242,7 @@ won't take effect until you reboot the system.
                     }
                     UnitComparison::UnequalNeedsReload if !units_to_restart.contains_key(unit) => {
                         units_to_reload.insert(unit.clone(), ());
-                        record_unit(RELOAD_LIST_FILE, &unit);
+                        record_unit(RELOAD_LIST_FILE, unit);
                     }
                     _ => {}
                 }
@@ -1344,7 +1338,6 @@ won't take effect until you reboot the system.
         if !units_to_stop_filtered.is_empty() {
             let mut units = units_to_stop_filtered
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1354,7 +1347,6 @@ won't take effect until you reboot the system.
         if !units_to_skip.is_empty() {
             let mut units = units_to_skip
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1382,7 +1374,7 @@ won't take effect until you reboot the system.
 
             // Detect template instances.
             if let Some((Some(template_name), Some(template_instance))) =
-                template_unit_re.captures(&unit).map(|captures| {
+                template_unit_re.captures(unit).map(|captures| {
                     (
                         captures.get(1).map(|c| c.as_str()),
                         captures.get(2).map(|c| c.as_str()),
@@ -1451,7 +1443,6 @@ won't take effect until you reboot the system.
         if !units_to_reload.is_empty() {
             let mut units = units_to_reload
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1461,7 +1452,6 @@ won't take effect until you reboot the system.
         if !units_to_restart.is_empty() {
             let mut units = units_to_restart
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1472,7 +1462,6 @@ won't take effect until you reboot the system.
         if !units_to_start_filtered.is_empty() {
             let mut units = units_to_start_filtered
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1488,7 +1477,6 @@ won't take effect until you reboot the system.
         if !units_to_stop_filtered.is_empty() {
             let mut units = units_to_stop_filtered
                 .keys()
-                .into_iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1496,12 +1484,9 @@ won't take effect until you reboot the system.
         }
 
         for unit in units_to_stop.keys() {
-            match systemd.stop_unit(unit, "replace") {
-                Ok(job_path) => {
-                    let mut j = submitted_jobs.borrow_mut();
-                    j.insert(job_path.to_owned(), Job::Stop);
-                }
-                Err(_) => {}
+            if let Ok(job_path) = systemd.stop_unit(unit, "replace") {
+                let mut j = submitted_jobs.borrow_mut();
+                j.insert(job_path.to_owned(), Job::Stop);
             };
         }
 
@@ -1511,7 +1496,6 @@ won't take effect until you reboot the system.
     if !units_to_skip.is_empty() {
         let mut units = units_to_skip
             .keys()
-            .into_iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1554,7 +1538,7 @@ won't take effect until you reboot the system.
 
         // Detect template instances.
         if let Some((Some(template_name), Some(template_instance))) =
-            template_unit_re.captures(&unit).map(|captures| {
+            template_unit_re.captures(unit).map(|captures| {
                 (
                     captures.get(1).map(|c| c.as_str()),
                     captures.get(2).map(|c| c.as_str()),
@@ -1738,7 +1722,6 @@ won't take effect until you reboot the system.
     if !units_to_reload.is_empty() {
         let mut units = units_to_reload
             .keys()
-            .into_iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1768,7 +1751,6 @@ won't take effect until you reboot the system.
     if !units_to_restart.is_empty() {
         let mut units = units_to_restart
             .keys()
-            .into_iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1801,7 +1783,6 @@ won't take effect until you reboot the system.
     if !units_to_start_filtered.is_empty() {
         let mut units = units_to_start_filtered
             .keys()
-            .into_iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
