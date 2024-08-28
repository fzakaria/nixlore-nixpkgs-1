From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnulibBootstrapHook: init
Date: Wed, 28 Aug 2024 15:44:44 +0000
Message-ID: <337961.patch.83d9424cd459@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961/commits/83d9424cd459270b64cda89991c6203de804ffc0
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/gnulib-bootstrap.sh           | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 19 ++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/gnulib-bootstrap.sh

diff --git a/pkgs/build-support/setup-hooks/gnulib-bootstrap.sh b/pkgs/build-support/setup-hooks/gnulib-bootstrap.sh
new file mode 100644
index 000000000000..92a6a6a74b79
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/gnulib-bootstrap.sh
@@ -0,0 +1,20 @@
+preConfigurePhases+=(gnulibBootstrapPhase)
+
+gnulibBootstrapPhase() {
+    runHook preGnulibBootstrap
+
+    local -a flagsArray=()
+    concatTo flagsArray gnulibBootstrapFlags
+
+    # For Gnulib’s build-aux/git-version-gen.
+    if [[ -z ${gnulibBootstrapDontWriteTarballVersion-} && -n ${version-} ]]; then
+        printf %s "$version" >.tarball-version
+    fi
+
+    cp @gnulib@/build-aux/bootstrap .
+    GNULIB_SRCDIR=@gnulib@ sh bootstrap \
+        --bootstrap-sync --no-git --gen \
+        "${flagsArray[@]}"
+
+    runHook postGnulibBootstrap
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42fdf5062dfe..4bd4f1ba908f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -184,6 +184,25 @@ with pkgs;
     autoconf = autoconf271;
   };
 
+  gnulibBootstrapHook = callPackage (
+    {
+      makeSetupHook,
+      gnulib,
+      autoconf,
+      automake,
+    }:
+    makeSetupHook {
+      name = "gnulib-bootstrap-hook";
+      propagatedBuildInputs = [
+        autoconf
+        automake
+      ];
+      substitutions = {
+        inherit gnulib;
+      };
+    } ../build-support/setup-hooks/gnulib-bootstrap.sh
+  ) { };
+
   autorestic = callPackage ../tools/backup/autorestic { };
 
   autoPatchelfHook = makeSetupHook {
