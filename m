From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ocamlPackages.mem_usage: init at 0.1.1
Date: Mon, 20 Jan 2025 21:47:40 +0000
Message-ID: <375385.patch.313bd3966a42@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385/commits/313bd3966a4244ac97e0fac558f6c8c430399c9f
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mem_usage/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mem_usage/default.nix

diff --git a/pkgs/development/ocaml-modules/mem_usage/default.nix b/pkgs/development/ocaml-modules/mem_usage/default.nix
new file mode 100644
index 000000000000..fd6ce148c8d8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mem_usage/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+}:
+
+buildDunePackage rec {
+  pname = "mem_usage";
+  version = "0.1.1";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "savonet";
+    repo = "ocaml-mem_usage";
+    tag = "v${version}";
+    hash = "sha256-Ig0MZdCt0JTcCxp15E69K2SsoPd7cKr5XocTo25CCzs=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/savonet/ocaml-mem_usage";
+    description = "Crossplatform library to get memory usage information";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dandellion ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 84d0d4032c01..5f19079cd129 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1079,6 +1079,8 @@ let
 
     melange = callPackage ../development/tools/ocaml/melange { };
 
+    mem_usage = callPackage ../development/ocaml-modules/mem_usage { };
+
     memprof-limits = callPackage ../development/ocaml-modules/memprof-limits { };
 
     memtrace = callPackage ../development/ocaml-modules/memtrace { };
