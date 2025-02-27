From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.mirage-mtime: init at 5.0.0
Date: Thu, 27 Feb 2025 08:07:01 +0000
Message-ID: <385499.patch.21409b645064@nixpkgs.nixlore.dev>
In-Reply-To: <385499@nixpkgs.nixlore.dev>
References: <385499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385499/commits/21409b645064edd905c1bcfadcbb1fda95dd2f39
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-mtime/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-mtime/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-mtime/default.nix b/pkgs/development/ocaml-modules/mirage-mtime/default.nix
new file mode 100644
index 000000000000..5293a65c7eee
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-mtime/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  mtime,
+  version ? "5.0.0",
+}:
+
+buildDunePackage {
+  pname = "mirage-mtime";
+
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-mtime/releases/download/v${version}/mirage-mtime-${version}.tbz";
+    hash = "sha256-IwdaAyZyj8gfRPxQP9SOwb28AbtVy9PY7qcr0Pns9GU=";
+  };
+
+  propagatedBuildInputs = [
+    mtime
+  ];
+
+  meta = {
+    description = "Monotonic time for MirageOS";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+    homepage = "https://github.com/mirage/mirage-mtime";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e494aa9830bd..6eedf4967f89 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1206,6 +1206,8 @@ let
 
     mirage-logs = callPackage ../development/ocaml-modules/mirage-logs { };
 
+    mirage-mtime = callPackage ../development/ocaml-modules/mirage-mtime { };
+
     mirage-nat = callPackage ../development/ocaml-modules/mirage-nat { };
 
     mirage-net = callPackage ../development/ocaml-modules/mirage-net { };
