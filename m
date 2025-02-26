From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.posix-math2: init at 2.2.0
Date: Wed, 26 Feb 2025 20:57:47 +0000
Message-ID: <385383.patch.a7e1ef28c44a@nixpkgs.nixlore.dev>
In-Reply-To: <385383@nixpkgs.nixlore.dev>
References: <385383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385383/commits/a7e1ef28c44a655b4638500274977860a0a4c2da
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/posix/math2.nix | 19 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/posix/math2.nix

diff --git a/pkgs/development/ocaml-modules/posix/math2.nix b/pkgs/development/ocaml-modules/posix/math2.nix
new file mode 100644
index 000000000000..e60116f0dedd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/posix/math2.nix
@@ -0,0 +1,19 @@
+{
+  buildDunePackage,
+  posix-base,
+  unix-errno,
+}:
+
+buildDunePackage {
+  pname = "posix-math2";
+  inherit (posix-base) src version;
+
+  propagatedBuildInputs = [
+    posix-base
+    unix-errno
+  ];
+
+  meta = posix-base.meta // {
+    description = "Bindings for posix math";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d2dae1c3e383..126211f525a5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1570,6 +1570,8 @@ let
 
     posix-base = callPackage ../development/ocaml-modules/posix/base.nix { };
 
+    posix-math2 = callPackage ../development/ocaml-modules/posix/math2.nix { };
+
     posix-socket = callPackage ../development/ocaml-modules/posix/socket.nix { };
 
     posix-time2 = callPackage ../development/ocaml-modules/posix/time2.nix { };
