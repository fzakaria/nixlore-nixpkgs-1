From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] switch-to-configuration-ng: use a set instead of a map to unit
Date: Fri, 15 Nov 2024 21:04:23 +0000
Message-ID: <356281.patch.a7d4bc8ea8ca@nixpkgs.nixlore.dev>
In-Reply-To: <356281@nixpkgs.nixlore.dev>
References: <356281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356281/commits/a7d4bc8ea8ca07359e00fddab112396f8741d86b
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/src/main.rs                           | 169 ++++++++----------
 1 file changed, 77 insertions(+), 92 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 61932cb55591..9ddc72efbad7 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1,6 +1,6 @@
 use std::{
     cell::RefCell,
-    collections::HashMap,
+    collections::{HashMap, HashSet},
     io::{BufRead, Read, Write},
     os::unix::{fs::PermissionsExt, process::CommandExt},
     path::{Path, PathBuf},
@@ -507,11 +507,11 @@ fn handle_modified_unit(
     new_base_unit_file: &Path,
     new_unit_info: Option<&UnitInfo>,
     active_cur: &HashMap<String, UnitState>,
-    units_to_stop: &mut HashMap<String, ()>,
-    units_to_start: &mut HashMap<String, ()>,
-    units_to_reload: &mut HashMap<String, ()>,
-    units_to_restart: &mut HashMap<String, ()>,
-    units_to_skip: &mut HashMap<String, ()>,
+    units_to_stop: &mut HashSet<String>,
+    units_to_start: &mut HashSet<String>,
+    units_to_reload: &mut HashSet<String>,
+    units_to_restart: &mut HashSet<String>,
+    units_to_skip: &mut HashSet<String>,
 ) -> Result<()> {
     let use_restart_as_stop_and_start = new_unit_info.is_none();
 
@@ -532,10 +532,10 @@ fn handle_modified_unit(
         // means that we may not get all changes into the running system but it's better than
         // crashing it.
         if unit == "-.mount" || unit == "nix.mount" {
-            units_to_reload.insert(unit.to_string(), ());
+            units_to_reload.insert(unit.to_string());
             record_unit(RELOAD_LIST_FILE, unit);
         } else {
-            units_to_restart.insert(unit.to_string(), ());
+            units_to_restart.insert(unit.to_string());
             record_unit(RESTART_LIST_FILE, unit);
         }
     } else if unit.ends_with(".socket") {
@@ -552,20 +552,20 @@ fn handle_modified_unit(
         };
 
         if parse_systemd_bool(new_unit_info, "Service", "X-ReloadIfChanged", false)
-            && !units_to_restart.contains_key(unit)
+            && !units_to_restart.contains(unit)
             && !(if use_restart_as_stop_and_start {
-                units_to_restart.contains_key(unit)
+                units_to_restart.contains(unit)
             } else {
-                units_to_stop.contains_key(unit)
+                units_to_stop.contains(unit)
             })
         {
-            units_to_reload.insert(unit.to_string(), ());
+            units_to_reload.insert(unit.to_string());
             record_unit(RELOAD_LIST_FILE, unit);
         } else if !parse_systemd_bool(new_unit_info, "Service", "X-RestartIfChanged", true)
             || parse_systemd_bool(new_unit_info, "Unit", "RefuseManualStop", false)
             || parse_systemd_bool(new_unit_info, "Unit", "X-OnlyManualStart", false)
         {
-            units_to_skip.insert(unit.to_string(), ());
+            units_to_skip.insert(unit.to_string());
         } else {
             // It doesn't make sense to stop and start non-services because they can't have
             // ExecStop=
@@ -573,10 +573,10 @@ fn handle_modified_unit(
                 || !unit.ends_with(".service")
             {
                 // This unit should be restarted instead of stopped and started.
-                units_to_restart.insert(unit.to_string(), ());
+                units_to_restart.insert(unit.to_string());
                 record_unit(RESTART_LIST_FILE, unit);
                 // Remove from units to reload so we don't restart and reload
-                if units_to_reload.contains_key(unit) {
+                if units_to_reload.contains(unit) {
                     units_to_reload.remove(unit);
                     unrecord_unit(RELOAD_LIST_FILE, unit);
                 }
@@ -608,18 +608,18 @@ fn handle_modified_unit(
                             // We can now be sure this is a socket-activated unit
 
                             if use_restart_as_stop_and_start {
-                                units_to_restart.insert(socket.to_string(), ());
+                                units_to_restart.insert(socket.to_string());
                             } else {
-                                units_to_stop.insert(socket.to_string(), ());
+                                units_to_stop.insert(socket.to_string());
                             }
 
                             // Only restart sockets that actually exist in new configuration:
                             if toplevel.join("etc/systemd/system").join(socket).exists() {
                                 if use_restart_as_stop_and_start {
-                                    units_to_restart.insert(socket.to_string(), ());
+                                    units_to_restart.insert(socket.to_string());
                                     record_unit(RESTART_LIST_FILE, socket);
                                 } else {
-                                    units_to_start.insert(socket.to_string(), ());
+                                    units_to_start.insert(socket.to_string());
                                     record_unit(START_LIST_FILE, socket);
                                 }
 
@@ -627,7 +627,7 @@ fn handle_modified_unit(
                             }
 
                             // Remove from units to reload so we don't restart and reload
-                            if units_to_reload.contains_key(unit) {
+                            if units_to_reload.contains(unit) {
                                 units_to_reload.remove(unit);
                                 unrecord_unit(RELOAD_LIST_FILE, unit);
                             }
@@ -640,21 +640,21 @@ fn handle_modified_unit(
                 // we're interrupted.
                 if !socket_activated {
                     if use_restart_as_stop_and_start {
-                        units_to_restart.insert(unit.to_string(), ());
+                        units_to_restart.insert(unit.to_string());
                         record_unit(RESTART_LIST_FILE, unit);
                     } else {
-                        units_to_start.insert(unit.to_string(), ());
+                        units_to_start.insert(unit.to_string());
                         record_unit(START_LIST_FILE, unit);
                     }
                 }
 
                 if use_restart_as_stop_and_start {
-                    units_to_restart.insert(unit.to_string(), ());
+                    units_to_restart.insert(unit.to_string());
                 } else {
-                    units_to_stop.insert(unit.to_string(), ());
+                    units_to_stop.insert(unit.to_string());
                 }
                 // Remove from units to reload so we don't restart and reload
-                if units_to_reload.contains_key(unit) {
+                if units_to_reload.contains(unit) {
                     units_to_reload.remove(unit);
                     unrecord_unit(RELOAD_LIST_FILE, unit);
                 }
@@ -695,16 +695,14 @@ fn unrecord_unit(p: impl AsRef<Path>, unit: &str) {
     }
 }
 
-fn map_from_list_file(p: impl AsRef<Path>) -> HashMap<String, ()> {
+fn map_from_list_file(p: impl AsRef<Path>) -> HashSet<String> {
     std::fs::read_to_string(p)
         .unwrap_or_default()
         .lines()
         .filter(|line| !line.is_empty())
         .into_iter()
-        .fold(HashMap::new(), |mut acc, line| {
-            acc.insert(line.to_string(), ());
-            acc
-        })
+        .map(|line| line.to_string())
+        .collect()
 }
 
 #[derive(Debug)]
@@ -783,17 +781,14 @@ fn path_to_unit_name(bin_path: &Path, path: &str) -> String {
     unit.trim().to_string()
 }
 
-// Returns a HashMap containing the same contents as the passed in `units`, minus the units in
+// Returns a set containing the same contents as the passed in `units`, minus the units in
 // `units_to_filter`.
-fn filter_units(
-    units_to_filter: &HashMap<String, ()>,
-    units: &HashMap<String, ()>,
-) -> HashMap<String, ()> {
-    let mut res = HashMap::new();
-
-    for (unit, _) in units {
-        if !units_to_filter.contains_key(unit) {
-            res.insert(unit.to_string(), ());
+fn filter_units(units_to_filter: &HashSet<String>, units: &HashSet<String>) -> HashSet<String> {
+    let mut res = HashSet::new();
+
+    for unit in units {
+        if !units_to_filter.contains(unit) {
+            res.insert(unit.to_string());
         }
     }
 
@@ -1056,9 +1051,9 @@ won't take effect until you reboot the system.
     let handler = SigHandler::Handler(handle_sigpipe);
     unsafe { signal::signal(Signal::SIGPIPE, handler) }.context("Failed to set SIGPIPE handler")?;
 
-    let mut units_to_stop = HashMap::new();
-    let mut units_to_skip = HashMap::new();
-    let mut units_to_filter = HashMap::new(); // units not shown
+    let mut units_to_stop = HashSet::new();
+    let mut units_to_skip = HashSet::new();
+    let mut units_to_filter = HashSet::new(); // units not shown
 
     let mut units_to_start = map_from_list_file(START_LIST_FILE);
     let mut units_to_restart = map_from_list_file(RESTART_LIST_FILE);
@@ -1155,7 +1150,7 @@ won't take effect until you reboot the system.
             {
                 let current_unit_info = parse_unit(&current_unit_file, &current_base_unit_file)?;
                 if parse_systemd_bool(Some(&current_unit_info), "Unit", "X-StopOnRemoval", true) {
-                    _ = units_to_stop.insert(unit.to_string(), ());
+                    _ = units_to_stop.insert(unit.to_string());
                 }
             } else if unit.ends_with(".target") {
                 let new_unit_info = parse_unit(&new_unit_file, &new_base_unit_file)?;
@@ -1179,11 +1174,11 @@ won't take effect until you reboot the system.
                         "X-OnlyManualStart",
                         false,
                     )) {
-                        units_to_start.insert(unit.to_string(), ());
+                        units_to_start.insert(unit.to_string());
                         record_unit(START_LIST_FILE, unit);
                         // Don't spam the user with target units that always get started.
                         if std::env::var("STC_DISPLAY_ALL_UNITS").as_deref() != Ok("1") {
-                            units_to_filter.insert(unit.to_string(), ());
+                            units_to_filter.insert(unit.to_string());
                         }
                     }
                 }
@@ -1202,7 +1197,7 @@ won't take effect until you reboot the system.
                     "X-StopOnReconfiguration",
                     false,
                 ) {
-                    units_to_stop.insert(unit.to_string(), ());
+                    units_to_stop.insert(unit.to_string());
                 }
             } else {
                 let current_unit_info = parse_unit(&current_unit_file, &current_base_unit_file)?;
@@ -1224,8 +1219,8 @@ won't take effect until you reboot the system.
                             &mut units_to_skip,
                         )?;
                     }
-                    UnitComparison::UnequalNeedsReload if !units_to_restart.contains_key(unit) => {
-                        units_to_reload.insert(unit.clone(), ());
+                    UnitComparison::UnequalNeedsReload if !units_to_restart.contains(unit) => {
+                        units_to_reload.insert(unit.clone());
                         record_unit(RELOAD_LIST_FILE, &unit);
                     }
                     _ => {}
@@ -1255,25 +1250,25 @@ won't take effect until you reboot the system.
                 if matches!(mountpoint.as_str(), "/" | "/nix") {
                     if current_filesystem.options != new_filesystem.options {
                         // Mount options changes, so remount it.
-                        units_to_reload.insert(unit.to_string(), ());
+                        units_to_reload.insert(unit.to_string());
                         record_unit(RELOAD_LIST_FILE, &unit)
                     } else {
                         // Don't unmount / or /nix if the device changed
-                        units_to_skip.insert(unit, ());
+                        units_to_skip.insert(unit);
                     }
                 } else {
                     // Filesystem type or device changed, so unmount and mount it.
-                    units_to_restart.insert(unit.to_string(), ());
+                    units_to_restart.insert(unit.to_string());
                     record_unit(RESTART_LIST_FILE, &unit);
                 }
             } else if current_filesystem.options != new_filesystem.options {
                 // Mount options changes, so remount it.
-                units_to_reload.insert(unit.to_string(), ());
+                units_to_reload.insert(unit.to_string());
                 record_unit(RELOAD_LIST_FILE, &unit)
             }
         } else {
             // Filesystem entry disappeared, so unmount it.
-            units_to_stop.insert(unit, ());
+            units_to_stop.insert(unit);
         }
     }
 
@@ -1321,8 +1316,7 @@ won't take effect until you reboot the system.
     if *action == Action::DryActivate {
         if !units_to_stop_filtered.is_empty() {
             let mut units = units_to_stop_filtered
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1331,8 +1325,7 @@ won't take effect until you reboot the system.
 
         if !units_to_skip.is_empty() {
             let mut units = units_to_skip
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1383,7 +1376,7 @@ won't take effect until you reboot the system.
 
             // Start units if they were not active previously
             if !current_active_units.contains_key(unit) {
-                units_to_start.insert(unit.to_string(), ());
+                units_to_start.insert(unit.to_string());
                 continue;
             }
 
@@ -1411,10 +1404,10 @@ won't take effect until you reboot the system.
             .lines()
         {
             if current_active_units.contains_key(unit)
-                && !units_to_restart.contains_key(unit)
-                && !units_to_stop.contains_key(unit)
+                && !units_to_restart.contains(unit)
+                && !units_to_stop.contains(unit)
             {
-                units_to_reload.insert(unit.to_string(), ());
+                units_to_reload.insert(unit.to_string());
                 record_unit(RELOAD_LIST_FILE, unit);
             }
         }
@@ -1428,8 +1421,7 @@ won't take effect until you reboot the system.
 
         if !units_to_reload.is_empty() {
             let mut units = units_to_reload
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1438,8 +1430,7 @@ won't take effect until you reboot the system.
 
         if !units_to_restart.is_empty() {
             let mut units = units_to_restart
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1449,8 +1440,7 @@ won't take effect until you reboot the system.
         let units_to_start_filtered = filter_units(&units_to_filter, &units_to_start);
         if !units_to_start_filtered.is_empty() {
             let mut units = units_to_start_filtered
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
@@ -1465,15 +1455,14 @@ won't take effect until you reboot the system.
     if !units_to_stop.is_empty() {
         if !units_to_stop_filtered.is_empty() {
             let mut units = units_to_stop_filtered
-                .keys()
-                .into_iter()
+                .iter()
                 .map(String::as_str)
                 .collect::<Vec<&str>>();
             units.sort_by_key(|name| name.to_lowercase());
             eprintln!("stopping the following units: {}", units.join(", "));
         }
 
-        for unit in units_to_stop.keys() {
+        for unit in &units_to_stop {
             match systemd.stop_unit(unit, "replace") {
                 Ok(job_path) => {
                     let mut j = submitted_jobs.borrow_mut();
@@ -1488,8 +1477,7 @@ won't take effect until you reboot the system.
 
     if !units_to_skip.is_empty() {
         let mut units = units_to_skip
-            .keys()
-            .into_iter()
+            .iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1555,7 +1543,7 @@ won't take effect until you reboot the system.
 
         // Start units if they were not active previously
         if !current_active_units.contains_key(unit) {
-            units_to_start.insert(unit.to_string(), ());
+            units_to_start.insert(unit.to_string());
             record_unit(START_LIST_FILE, unit);
             continue;
         }
@@ -1585,10 +1573,10 @@ won't take effect until you reboot the system.
         .lines()
     {
         if current_active_units.contains_key(unit)
-            && !units_to_restart.contains_key(unit)
-            && !units_to_stop.contains_key(unit)
+            && !units_to_restart.contains(unit)
+            && !units_to_stop.contains(unit)
         {
-            units_to_reload.insert(unit.to_string(), ());
+            units_to_reload.insert(unit.to_string());
             record_unit(RELOAD_LIST_FILE, unit);
         }
     }
@@ -1692,7 +1680,7 @@ won't take effect until you reboot the system.
     // deactivated because one of their requirements got stopped. If they are inactive but should
     // have been reloaded, the user probably expects them to be started.
     if !units_to_reload.is_empty() {
-        for (unit, _) in units_to_reload.clone() {
+        for unit in units_to_reload.clone() {
             if !unit_is_active(&dbus_conn, &unit)? {
                 // Figure out if we need to start the unit
                 let unit_info = parse_unit(
@@ -1702,7 +1690,7 @@ won't take effect until you reboot the system.
                 if !parse_systemd_bool(Some(&unit_info), "Unit", "RefuseManualStart", false)
                     || parse_systemd_bool(Some(&unit_info), "Unit", "X-OnlyManualStart", false)
                 {
-                    units_to_start.insert(unit.clone(), ());
+                    units_to_start.insert(unit.clone());
                     record_unit(START_LIST_FILE, &unit);
                 }
                 // Don't reload the unit, reloading would fail
@@ -1715,8 +1703,7 @@ won't take effect until you reboot the system.
     // Reload units that need it. This includes remounting changed mount units.
     if !units_to_reload.is_empty() {
         let mut units = units_to_reload
-            .keys()
-            .into_iter()
+            .iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1745,8 +1732,7 @@ won't take effect until you reboot the system.
     // Restart changed services (those that have to be restarted rather than stopped and started).
     if !units_to_restart.is_empty() {
         let mut units = units_to_restart
-            .keys()
-            .into_iter()
+            .iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
@@ -1778,15 +1764,14 @@ won't take effect until you reboot the system.
     let units_to_start_filtered = filter_units(&units_to_filter, &units_to_start);
     if !units_to_start_filtered.is_empty() {
         let mut units = units_to_start_filtered
-            .keys()
-            .into_iter()
+            .iter()
             .map(String::as_str)
             .collect::<Vec<&str>>();
         units.sort_by_key(|name| name.to_lowercase());
         eprintln!("starting the following units: {}", units.join(", "));
     }
 
-    for unit in units_to_start.keys() {
+    for unit in &units_to_start {
         match systemd.start_unit(unit, "replace") {
             Ok(job_path) => {
                 let mut jobs = submitted_jobs.borrow_mut();
@@ -1942,7 +1927,7 @@ fn main() -> anyhow::Result<()> {
 
 #[cfg(test)]
 mod tests {
-    use std::collections::HashMap;
+    use std::collections::{HashMap, HashSet};
 
     #[test]
     fn parse_fstab() {
@@ -1994,16 +1979,16 @@ invalid
     #[test]
     fn filter_units() {
         assert_eq!(
-            super::filter_units(&HashMap::from([]), &HashMap::from([])),
-            HashMap::from([])
+            super::filter_units(&HashSet::new(), &HashSet::new()),
+            HashSet::new()
         );
 
         assert_eq!(
             super::filter_units(
-                &HashMap::from([("foo".to_string(), ())]),
-                &HashMap::from([("foo".to_string(), ()), ("bar".to_string(), ())])
+                &HashSet::from(["foo".to_string()]),
+                &HashSet::from(["foo".to_string(), "bar".to_string()])
             ),
-            HashMap::from([("bar".to_string(), ())])
+            HashSet::from(["bar".to_string()])
         );
     }
 
