From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-npm-deps: refactor lockfile fixup
Date: Tue, 18 Jun 2024 09:59:46 +0000
Message-ID: <320738.patch.e77dbf293310@nixpkgs.nixlore.dev>
In-Reply-To: <320738@nixpkgs.nixlore.dev>
References: <320738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320738/commits/e77dbf2933101eaa92ac101d8e8a1cf4808b00bd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the lockfile fixup to utilize serde based structs for deserializing the lockfile.
---
 .../node/fetch-npm-deps/src/lockfile.rs       | 150 ++++++++++++++
 .../node/fetch-npm-deps/src/main.rs           | 184 ++++++++----------
 .../node/fetch-npm-deps/src/parse/lock.rs     | 132 ++++---------
 .../node/fetch-npm-deps/src/parse/mod.rs      |  34 ++--
 4 files changed, 285 insertions(+), 215 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-npm-deps/src/lockfile.rs

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/lockfile.rs b/pkgs/build-support/node/fetch-npm-deps/src/lockfile.rs
new file mode 100644
index 000000000000..8088a5cecc77
--- /dev/null
+++ b/pkgs/build-support/node/fetch-npm-deps/src/lockfile.rs
@@ -0,0 +1,150 @@
+use std::collections::HashMap;
+
+use serde::{Deserialize, Serialize};
+use serde_json::Value;
+
+#[derive(Debug, PartialEq)]
+pub enum NpmLockfile {
+    V1(NpmLockfileV1),
+    V2(NpmLockfileV2),
+    V3(NpmLockfileV3),
+}
+
+impl<'de> Deserialize<'de> for NpmLockfile {
+    fn deserialize<D>(deserializer: D) -> Result<Self, D::Error>
+    where
+        D: serde::Deserializer<'de>,
+    {
+        use serde::de::Error;
+
+        let value = Value::deserialize(deserializer)?;
+        let lockfile_version_field = value
+            .get("lockfileVersion")
+            .ok_or_else(|| Error::missing_field("lockfileVersion"))?;
+        let lockfile = match lockfile_version_field
+            .as_i64()
+            .ok_or_else(|| Error::custom("lockfileVersion is a not valid integer"))?
+        {
+            1 => NpmLockfile::V1(NpmLockfileV1::deserialize(value).map_err(|e| {
+                Error::custom(format!("Couldn't deserialize lockfile version 1: {e}"))
+            })?),
+            2 => NpmLockfile::V2(NpmLockfileV2::deserialize(value).map_err(|e| {
+                Error::custom(format!("Couldn't deserialize lockfile version 2: {e}"))
+            })?),
+            3 => NpmLockfile::V3(NpmLockfileV3::deserialize(value).map_err(|e| {
+                Error::custom(format!("Couldn't deserialize lockfile version 3: {e}"))
+            })?),
+            _ => {
+                return Err(Error::custom(
+                    "Unsupported lockfile version. Please open an issue!",
+                ))
+            }
+        };
+        Ok(lockfile)
+    }
+}
+
+impl Serialize for NpmLockfile {
+    fn serialize<S>(&self, serializer: S) -> Result<S::Ok, S::Error>
+    where
+        S: serde::Serializer,
+    {
+        // only used for serialization, we cannot use NpmLockfile here because of recursion
+        #[derive(Serialize)]
+        #[serde(untagged)]
+        enum SerializedNpmLockfile<'a> {
+            V1(&'a NpmLockfileV1),
+            V2(&'a NpmLockfileV2),
+            V3(&'a NpmLockfileV3),
+        }
+        #[derive(Serialize)]
+        #[serde(rename_all = "camelCase")]
+        struct VersionedLockfile<'a> {
+            lockfile_version: i64,
+            #[serde(flatten)]
+            lockfile: SerializedNpmLockfile<'a>,
+        }
+
+        let lockfile_version = self.lockfile_version().into();
+        let versioned_lockfile = VersionedLockfile {
+            lockfile_version,
+            lockfile: match self {
+                NpmLockfile::V1(lock) => SerializedNpmLockfile::V1(lock),
+                NpmLockfile::V2(lock) => SerializedNpmLockfile::V2(lock),
+                NpmLockfile::V3(lock) => SerializedNpmLockfile::V3(lock),
+            },
+        };
+        versioned_lockfile.serialize(serializer)
+    }
+}
+
+impl NpmLockfile {
+    pub fn lockfile_version(&self) -> i32 {
+        match self {
+            NpmLockfile::V1(_) => 1,
+            NpmLockfile::V2(_) => 2,
+            NpmLockfile::V3(_) => 3,
+        }
+    }
+}
+
+#[derive(Debug, Serialize, Deserialize, PartialEq)]
+pub struct NpmLockfileV1 {
+    #[serde(default)]
+    pub dependencies: HashMap<String, NpmDependency>,
+    #[serde(flatten)]
+    pub untyped: HashMap<String, Value>,
+}
+
+#[derive(Debug, Serialize, Deserialize, PartialEq, Default)]
+pub struct NpmDependency {
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub version: Option<String>,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub integrity: Option<String>,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub resolved: Option<String>,
+    #[serde(default, skip_serializing_if = "HashMap::is_empty")]
+    pub dependencies: HashMap<String, NpmDependency>,
+    #[serde(default)]
+    pub bundled: bool,
+    #[serde(flatten)]
+    pub untyped: HashMap<String, Value>,
+}
+
+#[derive(Debug, Serialize, Deserialize, PartialEq)]
+pub struct NpmLockfileV2 {
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub version: Option<String>,
+    #[serde(default, skip_serializing_if = "HashMap::is_empty")]
+    pub dependencies: HashMap<String, NpmDependency>,
+    #[serde(skip_serializing_if = "HashMap::is_empty")]
+    pub packages: HashMap<String, NpmPackage>,
+    #[serde(flatten)]
+    pub untyped: HashMap<String, Value>,
+}
+
+#[derive(Debug, Serialize, Deserialize, PartialEq, Default)]
+pub struct NpmPackage {
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub name: Option<String>,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub version: Option<String>,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub resolved: Option<String>,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub integrity: Option<String>,
+    #[serde(flatten)]
+    pub untyped: HashMap<String, Value>,
+}
+
+#[derive(Debug, Serialize, Deserialize, PartialEq)]
+pub struct NpmLockfileV3 {
+    pub name: String,
+    #[serde(default, skip_serializing_if = "Option::is_none")]
+    pub version: Option<String>,
+    #[serde(default, skip_serializing_if = "HashMap::is_empty")]
+    pub packages: HashMap<String, NpmPackage>,
+    #[serde(flatten)]
+    pub untyped: HashMap<String, Value>,
+}
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
index cb06d32600e8..4a26f1cd5c0a 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
@@ -1,9 +1,9 @@
 #![warn(clippy::pedantic)]
 
 use crate::cacache::{Cache, Key};
-use anyhow::{anyhow, bail};
+use anyhow::anyhow;
+use lockfile::{NpmDependency, NpmLockfile, NpmPackage};
 use rayon::prelude::*;
-use serde_json::{Map, Value};
 use std::{
     collections::HashMap,
     env, fs,
@@ -15,6 +15,7 @@ use url::Url;
 use walkdir::WalkDir;
 
 mod cacache;
+mod lockfile;
 mod parse;
 mod util;
 
@@ -37,67 +38,24 @@ fn cache_map_path() -> Option<PathBuf> {
 /// If no fixups were performed, `None` is returned and the lockfile structure should be left as-is. If fixups were performed, the
 /// `dependencies` key in v2 lockfiles designed for backwards compatibility with v1 parsers is removed because of inconsistent data.
 fn fixup_lockfile(
-    mut lock: Map<String, Value>,
-    cache: &Option<HashMap<String, String>>,
-) -> anyhow::Result<Option<Map<String, Value>>> {
+    mut lock: NpmLockfile,
+    cache: Option<&HashMap<String, String>>,
+) -> anyhow::Result<Option<NpmLockfile>> {
     let mut fixed = false;
 
-    match lock
-        .get("lockfileVersion")
-        .ok_or_else(|| anyhow!("couldn't get lockfile version"))?
-        .as_i64()
-        .ok_or_else(|| anyhow!("lockfile version isn't an int"))?
-    {
-        1 => fixup_v1_deps(
-            lock.get_mut("dependencies")
-                .unwrap()
-                .as_object_mut()
-                .unwrap(),
-            cache,
-            &mut fixed,
-        ),
-        2 | 3 => {
-            for package in lock
-                .get_mut("packages")
-                .ok_or_else(|| anyhow!("couldn't get packages"))?
-                .as_object_mut()
-                .ok_or_else(|| anyhow!("packages isn't a map"))?
-                .values_mut()
-            {
-                if let Some(Value::String(resolved)) = package.get("resolved") {
-                    if let Some(Value::String(integrity)) = package.get("integrity") {
-                        if resolved.starts_with("git+ssh://") {
-                            fixed = true;
-
-                            package
-                                .as_object_mut()
-                                .ok_or_else(|| anyhow!("package isn't a map"))?
-                                .remove("integrity");
-                        } else if let Some(cache_hashes) = cache {
-                            let cache_hash = cache_hashes
-                                .get(resolved)
-                                .expect("dependency should have a hash");
-
-                            if integrity != cache_hash {
-                                fixed = true;
-
-                                *package
-                                    .as_object_mut()
-                                    .ok_or_else(|| anyhow!("package isn't a map"))?
-                                    .get_mut("integrity")
-                                    .unwrap() = Value::String(cache_hash.clone());
-                            }
-                        }
-                    }
-                }
-            }
-
+    match &mut lock {
+        NpmLockfile::V1(lock) => fixup_v1_deps(&mut lock.dependencies, cache, &mut fixed),
+        NpmLockfile::V2(lock) => {
+            fixup_v2_deps(&mut lock.packages, cache, &mut fixed);
             if fixed {
-                lock.remove("dependencies");
+                lock.dependencies.clear();
             }
         }
-        v => bail!("unsupported lockfile version {v}"),
-    }
+        NpmLockfile::V3(lock) => {
+            // v3 just uses v2 format, without backwards compatibility to v1
+            fixup_v2_deps(&mut lock.packages, cache, &mut fixed);
+        }
+    };
 
     if fixed {
         Ok(Some(lock))
@@ -108,47 +66,62 @@ fn fixup_lockfile(
 
 // Recursive helper to fixup v1 lockfile deps
 fn fixup_v1_deps(
-    dependencies: &mut Map<String, Value>,
-    cache: &Option<HashMap<String, String>>,
+    dependencies: &mut HashMap<String, NpmDependency>,
+    cache: Option<&HashMap<String, String>>,
     fixed: &mut bool,
 ) {
-    for dep in dependencies.values_mut() {
-        if let Some(Value::String(resolved)) = dep
-            .as_object()
-            .expect("v1 dep must be object")
-            .get("resolved")
+    for (_, dependency) in dependencies.iter_mut() {
+        if let NpmDependency {
+            resolved: Some(resolved),
+            integrity: Some(integrity),
+            ..
+        } = dependency
         {
-            if let Some(Value::String(integrity)) = dep
-                .as_object()
-                .expect("v1 dep must be object")
-                .get("integrity")
-            {
-                if resolved.starts_with("git+ssh://") {
+            if resolved.starts_with("git+ssh://") {
+                *fixed = true;
+                dependency.integrity = None;
+            } else if let Some(cache_hashes) = cache {
+                let cache_hash = cache_hashes
+                    .get(&resolved.to_string())
+                    .expect("dependency should have a hash");
+                if integrity != cache_hash {
                     *fixed = true;
-
-                    dep.as_object_mut()
-                        .expect("v1 dep must be object")
-                        .remove("integrity");
-                } else if let Some(cache_hashes) = cache {
-                    let cache_hash = cache_hashes
-                        .get(resolved)
-                        .expect("dependency should have a hash");
-
-                    if integrity != cache_hash {
-                        *fixed = true;
-
-                        *dep.as_object_mut()
-                            .expect("v1 dep must be object")
-                            .get_mut("integrity")
-                            .unwrap() = Value::String(cache_hash.clone());
-                    }
+                    dependency.integrity = Some(cache_hash.clone());
                 }
             }
         }
+        if !dependency.dependencies.is_empty() {
+            fixup_v1_deps(&mut dependency.dependencies, cache, fixed);
+        }
+    }
+}
 
-        if let Some(Value::Object(more_deps)) = dep.as_object_mut().unwrap().get_mut("dependencies")
+fn fixup_v2_deps(
+    packages: &mut HashMap<String, NpmPackage>,
+    cache: Option<&HashMap<String, String>>,
+    fixed: &mut bool,
+) {
+    for (_, package) in packages {
+        if let NpmPackage {
+            resolved: Some(resolved),
+            integrity: Some(integrity),
+            ..
+        } = package
         {
-            fixup_v1_deps(more_deps, cache, fixed);
+            if resolved.starts_with("git+ssh://") {
+                *fixed = true;
+                package.integrity = None;
+            } else if let Some(cache_hashes) = cache {
+                let cache_hash = cache_hashes
+                    .get(&resolved.to_string())
+                    .expect("dependency should have a hash");
+
+                if integrity != cache_hash {
+                    *fixed = true;
+
+                    package.integrity = Some(cache_hash.clone());
+                }
+            }
         }
     }
 }
@@ -198,13 +171,13 @@ fn main() -> anyhow::Result<()> {
     }
 
     if args[1] == "--fixup-lockfile" {
-        let lock = serde_json::from_str(&fs::read_to_string(&args[2])?)?;
+        let lock: NpmLockfile = serde_json::from_str(&fs::read_to_string(&args[2])?)?;
 
         let cache = cache_map_path()
             .map(|map_path| Ok::<_, anyhow::Error>(serde_json::from_slice(&fs::read(map_path)?)?))
             .transpose()?;
 
-        if let Some(fixed) = fixup_lockfile(lock, &cache)? {
+        if let Some(fixed) = fixup_lockfile(lock, cache.as_ref())? {
             println!("Fixing lockfile");
 
             fs::write(&args[2], serde_json::to_string(&fixed)?)?;
@@ -277,11 +250,12 @@ mod tests {
     use std::collections::HashMap;
 
     use super::fixup_lockfile;
+    use super::lockfile::NpmLockfile;
     use serde_json::json;
 
     #[test]
     fn lockfile_fixup() -> anyhow::Result<()> {
-        let input = json!({
+        let input: NpmLockfile = serde_json::from_value(json!({
             "lockfileVersion": 2,
             "name": "foo",
             "packages": {
@@ -305,9 +279,9 @@ mod tests {
                     "integrity": "sha512-foo"
                 },
             }
-        });
+        }))?;
 
-        let expected = json!({
+        let expected: NpmLockfile = serde_json::from_value(json!({
             "lockfileVersion": 2,
             "name": "foo",
             "packages": {
@@ -330,7 +304,7 @@ mod tests {
                     "integrity": "sha512-foo"
                 },
             }
-        });
+        }))?;
 
         let mut hashes = HashMap::new();
 
@@ -346,17 +320,14 @@ mod tests {
 
         hashes.insert(String::from("foo"), String::from("sha512-foo"));
 
-        assert_eq!(
-            fixup_lockfile(input.as_object().unwrap().clone(), &Some(hashes))?,
-            Some(expected.as_object().unwrap().clone())
-        );
+        assert_eq!(fixup_lockfile(input, Some(&hashes))?, Some(expected));
 
         Ok(())
     }
 
     #[test]
     fn lockfile_v1_fixup() -> anyhow::Result<()> {
-        let input = json!({
+        let input: NpmLockfile = serde_json::from_value(json!({
             "lockfileVersion": 1,
             "name": "foo",
             "dependencies": {
@@ -379,9 +350,9 @@ mod tests {
                     },
                 },
             }
-        });
+        }))?;
 
-        let expected = json!({
+        let expected: NpmLockfile = serde_json::from_value(json!({
             "lockfileVersion": 1,
             "name": "foo",
             "dependencies": {
@@ -403,7 +374,7 @@ mod tests {
                     },
                 },
             }
-        });
+        }))?;
 
         let mut hashes = HashMap::new();
 
@@ -419,10 +390,7 @@ mod tests {
 
         hashes.insert(String::from("foo"), String::from("sha512-foo"));
 
-        assert_eq!(
-            fixup_lockfile(input.as_object().unwrap().clone(), &Some(hashes))?,
-            Some(expected.as_object().unwrap().clone())
-        );
+        assert_eq!(fixup_lockfile(input, Some(&hashes))?, Some(expected));
 
         Ok(())
     }
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs
index 49bba8780c97..f3ff50ed2d7f 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs
@@ -1,4 +1,5 @@
-use anyhow::{anyhow, bail, Context};
+use crate::lockfile::{NpmDependency, NpmLockfile, NpmPackage};
+use anyhow::{anyhow, Context};
 use rayon::slice::ParallelSliceMut;
 use serde::{
     de::{self, Visitor},
@@ -11,26 +12,17 @@ use std::{
 };
 use url::Url;
 
-pub(super) fn packages(content: &str) -> anyhow::Result<Vec<Package>> {
-    let lockfile: Lockfile = serde_json::from_str(content)?;
+pub(super) fn extract_packages(content: &str) -> anyhow::Result<Vec<NpmPackage>> {
+    let lockfile: NpmLockfile = serde_json::from_str(content)?;
 
-    let mut packages = match lockfile.version {
-        1 => {
+    let mut packages = match lockfile {
+        NpmLockfile::V1(lock) => {
             let initial_url = get_initial_url()?;
 
-            to_new_packages(lockfile.dependencies.unwrap_or_default(), &initial_url)?
+            to_new_packages(lock.dependencies, &initial_url)?
         }
-        2 | 3 => lockfile
-            .packages
-            .unwrap_or_default()
-            .into_iter()
-            .filter(|(n, p)| !n.is_empty() && matches!(p.resolved, Some(UrlOrString::Url(_))))
-            .map(|(n, p)| Package { name: Some(n), ..p })
-            .collect(),
-        _ => bail!(
-            "We don't support lockfile version {}, please file an issue.",
-            lockfile.version
-        ),
+        NpmLockfile::V2(lock) => get_valid_external_dependencies(lock.packages),
+        NpmLockfile::V3(lock) => get_valid_external_dependencies(lock.packages),
     };
 
     packages.par_sort_by(|x, y| {
@@ -51,46 +43,14 @@ pub(super) fn packages(content: &str) -> anyhow::Result<Vec<Package>> {
     Ok(packages)
 }
 
-#[derive(Deserialize)]
-struct Lockfile {
-    #[serde(rename = "lockfileVersion")]
-    version: u8,
-    dependencies: Option<HashMap<String, OldPackage>>,
-    packages: Option<HashMap<String, Package>>,
-}
-
-#[derive(Deserialize)]
-struct OldPackage {
-    version: UrlOrString,
-    #[serde(default)]
-    bundled: bool,
-    resolved: Option<UrlOrString>,
-    integrity: Option<HashCollection>,
-    dependencies: Option<HashMap<String, OldPackage>>,
-}
-
-#[derive(Debug, Deserialize, PartialEq, Eq)]
-pub(super) struct Package {
-    #[serde(default)]
-    pub(super) name: Option<String>,
-    pub(super) resolved: Option<UrlOrString>,
-    pub(super) integrity: Option<HashCollection>,
-}
-
-#[derive(Debug, Deserialize, PartialEq, Eq, PartialOrd, Ord)]
-#[serde(untagged)]
-pub(super) enum UrlOrString {
-    Url(Url),
-    String(String),
-}
-
-impl fmt::Display for UrlOrString {
-    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
-        match self {
-            UrlOrString::Url(url) => url.fmt(f),
-            UrlOrString::String(string) => string.fmt(f),
-        }
-    }
+fn get_valid_external_dependencies(packages: HashMap<String, NpmPackage>) -> Vec<NpmPackage> {
+    packages
+        .into_iter()
+        .filter(|(n, p)| {
+            !n.is_empty() && matches!(p.resolved.as_ref().map(|r| Url::parse(&r)), Some(Ok(_)))
+        })
+        .map(|(n, p)| NpmPackage { name: Some(n), ..p })
+        .collect()
 }
 
 #[derive(Debug, PartialEq, Eq)]
@@ -200,9 +160,9 @@ impl Ord for Hash {
 
 #[allow(clippy::case_sensitive_file_extension_comparisons)]
 fn to_new_packages(
-    old_packages: HashMap<String, OldPackage>,
+    old_packages: HashMap<String, NpmDependency>,
     initial_url: &Url,
-) -> anyhow::Result<Vec<Package>> {
+) -> anyhow::Result<Vec<NpmPackage>> {
     let mut new = Vec::new();
 
     for (name, mut package) in old_packages {
@@ -213,10 +173,10 @@ fn to_new_packages(
             continue;
         }
 
-        if let UrlOrString::Url(v) = &package.version {
+        if let Some(Ok(v)) = package.version.as_ref().map(|v| Url::parse(v)) {
             if v.scheme() == "npm" {
-                if let Some(UrlOrString::Url(ref url)) = &package.resolved {
-                    package.version = UrlOrString::Url(url.clone());
+                if let Some(Ok(url)) = &package.resolved.as_deref().map(Url::parse) {
+                    package.version = Some(url.to_string());
                 }
             } else {
                 for (scheme, host) in [
@@ -238,7 +198,7 @@ fn to_new_packages(
 
                             new_url.set_fragment(v.fragment());
 
-                            UrlOrString::Url(new_url)
+                            Some(new_url.to_string())
                         };
 
                         break;
@@ -247,18 +207,19 @@ fn to_new_packages(
             }
         }
 
-        new.push(Package {
+        new.push(NpmPackage {
             name: Some(name),
-            resolved: if matches!(package.version, UrlOrString::Url(_)) {
-                Some(package.version)
+            resolved: if let Some(Ok(_)) = package.version.as_ref().map(|v| Url::parse(&v)) {
+                package.version
             } else {
                 package.resolved
             },
             integrity: package.integrity,
+            ..Default::default()
         });
 
-        if let Some(dependencies) = package.dependencies {
-            new.append(&mut to_new_packages(dependencies, initial_url)?);
+        if !package.dependencies.is_empty() {
+            new.append(&mut to_new_packages(package.dependencies, initial_url)?);
         }
     }
 
@@ -271,15 +232,12 @@ fn get_initial_url() -> anyhow::Result<Url> {
 
 #[cfg(test)]
 mod tests {
-    use super::{
-        get_initial_url, packages, to_new_packages, Hash, HashCollection, OldPackage, Package,
-        UrlOrString,
-    };
+    use super::{get_initial_url, extract_packages, to_new_packages, Hash, HashCollection};
+    use crate::lockfile::{NpmDependency, NpmPackage};
     use std::{
         cmp::Ordering,
         collections::{HashMap, HashSet},
     };
-    use url::Url;
 
     #[test]
     fn git_shorthand_v1() -> anyhow::Result<()> {
@@ -287,17 +245,12 @@ mod tests {
             let mut o = HashMap::new();
             o.insert(
                 String::from("sqlite3"),
-                OldPackage {
-                    version: UrlOrString::Url(
-                        Url::parse(
-                            "github:mapbox/node-sqlite3#593c9d498be2510d286349134537e3bf89401c4a",
-                        )
-                        .unwrap(),
+                NpmDependency {
+                    version: Some(
+                        "github:mapbox/node-sqlite3#593c9d498be2510d286349134537e3bf89401c4a"
+                            .to_string(),
                     ),
-                    bundled: false,
-                    resolved: None,
-                    integrity: None,
-                    dependencies: None,
+                    ..Default::default()
                 },
             );
             o
@@ -308,10 +261,10 @@ mod tests {
         let new = to_new_packages(old, &initial_url)?;
 
         assert_eq!(new.len(), 1, "new packages map should contain 1 value");
-        assert_eq!(new[0], Package {
+        assert_eq!(new[0], NpmPackage {
             name: Some(String::from("sqlite3")),
-            resolved: Some(UrlOrString::Url(Url::parse("git+ssh://git@github.com/mapbox/node-sqlite3.git#593c9d498be2510d286349134537e3bf89401c4a").unwrap())),
-            integrity: None
+            resolved: Some("git+ssh://git@github.com/mapbox/node-sqlite3.git#593c9d498be2510d286349134537e3bf89401c4a".to_string()),
+            ..Default::default()
         });
 
         Ok(())
@@ -338,7 +291,7 @@ mod tests {
 
     #[test]
     fn parse_lockfile_correctly() {
-        let packages = packages(
+        let packages = extract_packages(
             r#"{
                 "name": "node-ddr",
                 "version": "1.0.0",
@@ -361,10 +314,7 @@ mod tests {
         assert_eq!(packages.len(), 1);
         assert_eq!(
             packages[0].resolved,
-            Some(UrlOrString::Url(
-                Url::parse("https://registry.npmjs.org/string-width/-/string-width-4.2.3.tgz")
-                    .unwrap()
-            ))
+            Some("https://registry.npmjs.org/string-width/-/string-width-4.2.3.tgz".to_string())
         );
     }
 }
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
index 0bca33f03915..ade4f8fda749 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
@@ -1,5 +1,6 @@
+use crate::lockfile::NpmPackage;
 use anyhow::{anyhow, bail, Context};
-use lock::UrlOrString;
+use lock::HashCollection;
 use log::{debug, info};
 use rayon::prelude::*;
 use serde_json::{Map, Value};
@@ -22,7 +23,7 @@ pub fn lockfile(
 ) -> anyhow::Result<Vec<Package>> {
     debug!("parsing lockfile with contents:\n{content}");
 
-    let mut packages = lock::packages(content)
+    let mut packages = lock::extract_packages(content)
         .context("failed to extract packages from lockfile")?
         .into_par_iter()
         .map(|p| {
@@ -114,14 +115,11 @@ enum Specifics {
 }
 
 impl Package {
-    fn from_lock(pkg: lock::Package) -> anyhow::Result<Package> {
-        let mut resolved = match pkg
+    fn from_lock(pkg: NpmPackage) -> anyhow::Result<Package> {
+        let mut resolved = pkg
             .resolved
-            .expect("at this point, packages should have URLs")
-        {
-            UrlOrString::Url(u) => u,
-            UrlOrString::String(_) => panic!("at this point, all packages should have URLs"),
-        };
+            .and_then(|url| Url::parse(&url).ok())
+            .expect("at this point, packages should have URLs");
 
         let specifics = match get_hosted_git_url(&resolved)? {
             Some(hosted) => {
@@ -155,13 +153,17 @@ impl Package {
 
                 Specifics::Git { workdir }
             }
-            None => Specifics::Registry {
-                integrity: pkg
-                    .integrity
-                    .expect("non-git dependencies should have associated integrity")
-                    .into_best()
-                    .expect("non-git dependencies should have non-empty associated integrity"),
-            },
+            None => {
+                let hash_collection = HashCollection::from_str(
+                    pkg.integrity
+                        .expect("non-git dependencies should have associated integrity"),
+                )?;
+                Specifics::Registry {
+                    integrity: hash_collection
+                        .into_best()
+                        .expect("non-git dependencies should have non-empty associated integrity"),
+                }
+            }
         };
 
         Ok(Package {
