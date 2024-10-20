From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-cpp: add patch to fix detect cgroups
Date: Sun, 20 Oct 2024 22:37:45 +0000
Message-ID: <350109.patch.4400a3b902f2@nixpkgs.nixlore.dev>
In-Reply-To: <350109@nixpkgs.nixlore.dev>
References: <350109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350109/commits/4400a3b902f2f34cc3fdd5830e8cde77ff6a4824
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-cpp/package.nix             |  2 ++
 .../an/ananicy-cpp/reliable-mounts-file.patch       | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index e34bebff8f26..424df2427495 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -36,6 +36,8 @@ clangStdenv.mkDerivation (finalAttrs: {
       hash = "sha256-C+7x/VpVwewXEPwibi7GxGfjuhDkhcjTyGbZHlYL2Bs=";
     })
     ./match-wrappers.patch
+    # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/merge_requests/27
+    ./reliable-mounts-file.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch b/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch
new file mode 100644
index 000000000000..9daccc3d94e2
--- /dev/null
+++ b/pkgs/by-name/an/ananicy-cpp/reliable-mounts-file.patch
@@ -0,0 +1,13 @@
+diff --git a/src/platform/linux/cgroups.cpp b/src/platform/linux/cgroups.cpp
+index 766fd2f5247ce64eb7dfd45e5551f41773eaa18b..d27dbf724bdf5097dfda0c8d4eaaadb3e81f70b3 100644
+--- a/src/platform/linux/cgroups.cpp
++++ b/src/platform/linux/cgroups.cpp
+@@ -223,7 +223,7 @@ control_groups::cgroup_info control_groups::get_cgroup_version(bool reset) {
+   }
+ 
+   if (!info.has_value()) {
+-    std::ifstream mtab("/etc/mtab");
++    std::ifstream mtab("/proc/self/mounts");
+     while (mtab) {
+       std::string       word, line;
+       fs::path          cgroup_path;
