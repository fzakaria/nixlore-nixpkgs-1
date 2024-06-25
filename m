From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.joblib: add nix_build_env.patch
Date: Tue, 25 Jun 2024 10:42:56 +0000
Message-ID: <322374.patch.70caeb3c94e6@nixpkgs.nixlore.dev>
In-Reply-To: <322374@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374/commits/70caeb3c94e6482c64ab7be04e4c91faba1787c4
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/joblib/default.nix         |  5 ++++
 .../python-modules/joblib/nix_build_env.patch | 28 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/joblib/nix_build_env.patch

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index 31c0bd536fd7..1ee28de14ae1 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
     hash = "sha256-/II5E97u7UkfQ87DU+TWQ2IdsmQf24QRCfgSwUtgSBI=";
   };
 
+  patches = [
+    # Ignore phys core information in sandbox env, and consider NIX_BUILD_CORES
+    ./nix_build_env.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/joblib/nix_build_env.patch b/pkgs/development/python-modules/joblib/nix_build_env.patch
new file mode 100644
index 000000000000..ee256e7f427f
--- /dev/null
+++ b/pkgs/development/python-modules/joblib/nix_build_env.patch
@@ -0,0 +1,28 @@
+diff --git a/joblib/externals/loky/backend/context.py b/joblib/externals/loky/backend/context.py
+index d0f5903..a3310f0 100644
+--- a/joblib/externals/loky/backend/context.py
++++ b/joblib/externals/loky/backend/context.py
+@@ -126,6 +126,11 @@ def cpu_count(only_physical_cores=False):
+         # Respect user setting
+         return max(cpu_count_user, 1)
+ 
++    if sys.platform == "linux" and not os.path.exists("/sys/devices/system/cpu/possible"):
++        # lscpu which used on linux, uses /sys/devices/system/cpu/possible
++        # which is not availble in nix sandbox environment
++        return aggregate_cpu_count
++
+     cpu_count_physical, exception = _count_physical_cores()
+     if cpu_count_physical != "not found":
+         return cpu_count_physical
+@@ -226,7 +231,10 @@ def _cpu_count_user(os_cpu_count):
+     # User defined soft-limit passed as a loky specific environment variable.
+     cpu_count_loky = int(os.environ.get("LOKY_MAX_CPU_COUNT", os_cpu_count))
+ 
+-    return min(cpu_count_affinity, cpu_count_cgroup, cpu_count_loky)
++    # If used inside nix build, consider NIX_BUILD_CORES as well
++    cpu_count_nix = int(os.environ.get("NIX_BUILD_CORES", os_cpu_count))
++
++    return min(cpu_count_affinity, cpu_count_cgroup, cpu_count_loky, cpu_count_nix)
+ 
+ 
+ def _count_physical_cores():
