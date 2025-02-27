From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.mirage-sleep: init at 4.0.0
Date: Thu, 27 Feb 2025 08:07:00 +0000
Message-ID: <385499.patch.e81e75f86e8d@nixpkgs.nixlore.dev>
In-Reply-To: <385499@nixpkgs.nixlore.dev>
References: <385499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385499/commits/e81e75f86e8dd0a5e5a52135ff012c97d92db2ab
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-sleep/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-sleep/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-sleep/default.nix b/pkgs/development/ocaml-modules/mirage-sleep/default.nix
new file mode 100644
index 000000000000..13223546ebfc
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-sleep/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  lwt,
+  duration,
+  version ? "4.0.0",
+}:
+
+buildDunePackage {
+  inherit version;
+  pname = "mirage-sleep";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-sleep/releases/download/v${version}/mirage-sleep-${version}.tbz";
+    hash = "sha256-J7cw7sE3EE3BIhSdwD1KV3VeXjEqviVmys3LgGhEE/A=";
+  };
+
+  propagatedBuildInputs = [
+    duration
+    lwt
+  ];
+
+  meta = {
+    description = "Sleep operations for MirageOS";
+    homepage = "https://github.com/mirage/mirage-sleep";
+    changelog = "https://raw.githubusercontent.com/mirage/mirage-sleep/refs/tags/v${version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d2dae1c3e383..e494aa9830bd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1224,6 +1224,8 @@ let
 
     mirage-runtime = callPackage ../development/ocaml-modules/mirage/runtime.nix { };
 
+    mirage-sleep = callPackage ../development/ocaml-modules/mirage-sleep { };
+
     mirage-time = callPackage ../development/ocaml-modules/mirage-time { };
 
     mirage-time-unix = callPackage ../development/ocaml-modules/mirage-time/unix.nix { };
