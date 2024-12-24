From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ananicy-cpp: unvendor mtabs upstream patch
Date: Tue, 24 Dec 2024 14:20:55 +0000
Message-ID: <367927.patch.9a1f8947df4d@nixpkgs.nixlore.dev>
In-Reply-To: <367927@nixpkgs.nixlore.dev>
References: <367927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367927/commits/9a1f8947df4d6a0357206e26c111aee38f215483
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-cpp/package.nix             | 12 ++++++++----
 .../an/ananicy-cpp/reliable-mounts-file.patch       | 13 -------------
 2 files changed, 8 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index 1539f89b4f37..5727654ea527 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -29,15 +29,19 @@ clangStdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # FIXME: remove this when updating to next stable release
+    ./match-wrappers.patch
+
+    # FIXME: remove these when updating to next stable release
     (fetchpatch {
       name = "allow-regex-pattern-matching.patch";
       url = "https://gitlab.com/ananicy-cpp/ananicy-cpp/-/commit/6ea2dccceec39b6c4913f617dad81d859aa20f24.patch";
       hash = "sha256-C+7x/VpVwewXEPwibi7GxGfjuhDkhcjTyGbZHlYL2Bs=";
     })
-    ./match-wrappers.patch
-    # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/merge_requests/27
-    ./reliable-mounts-file.patch
+    (fetchpatch {
+      name = "use-a-reliable-path-for-mounts-file.patch";
+      url = "https://gitlab.com/ananicy-cpp/ananicy-cpp/-/commit/de6f11978db98bfd13a1e87dcdab61dbe6496710.patch";
+      hash = "sha256-9bJlFCClddlAEknfqp7Gcij7NX6tqohE2wqoalLoN5I=";
+    })
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch b/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch
deleted file mode 100644
index 9daccc3d94e2..000000000000
--- a/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/platform/linux/cgroups.cpp b/src/platform/linux/cgroups.cpp
-index 766fd2f5247ce64eb7dfd45e5551f41773eaa18b..d27dbf724bdf5097dfda0c8d4eaaadb3e81f70b3 100644
---- a/src/platform/linux/cgroups.cpp
-+++ b/src/platform/linux/cgroups.cpp
-@@ -223,7 +223,7 @@ control_groups::cgroup_info control_groups::get_cgroup_version(bool reset) {
-   }
- 
-   if (!info.has_value()) {
--    std::ifstream mtab("/etc/mtab");
-+    std::ifstream mtab("/proc/self/mounts");
-     while (mtab) {
-       std::string       word, line;
-       fs::path          cgroup_path;
