From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/65] ocamlPackages.h2: init h2-lwt, h2-lwt-unix at 0.13.0
Date: Sat, 28 Dec 2024 23:19:12 +0000
Message-ID: <368949.patch.87f28863841c@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/87f28863841c9b7145c22846e5247b3085d797b7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/h2/lwt-unix.nix | 23 +++++++++++++++++++
 pkgs/development/ocaml-modules/h2/lwt.nix     | 22 ++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/h2/lwt-unix.nix
 create mode 100644 pkgs/development/ocaml-modules/h2/lwt.nix

diff --git a/pkgs/development/ocaml-modules/h2/lwt-unix.nix b/pkgs/development/ocaml-modules/h2/lwt-unix.nix
new file mode 100644
index 000000000000..fa335e71e1e6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/h2/lwt-unix.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  h2,
+  h2-lwt,
+  gluten-lwt-unix,
+  faraday-lwt-unix,
+}:
+
+buildDunePackage {
+  pname = "h2-lwt-unix";
+
+  inherit (h2) src version;
+
+  propagatedBuildInputs = [
+    gluten-lwt-unix
+    faraday-lwt-unix
+    h2-lwt
+  ];
+
+  meta = h2.meta // {
+    description = "Lwt Unix support for h2";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/h2/lwt.nix b/pkgs/development/ocaml-modules/h2/lwt.nix
new file mode 100644
index 000000000000..ea755bae592b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/h2/lwt.nix
@@ -0,0 +1,22 @@
+{
+  buildDunePackage,
+  h2,
+  lwt,
+  gluten-lwt,
+}:
+
+buildDunePackage {
+  pname = "h2-lwt";
+
+  inherit (h2) src version;
+
+  propagatedBuildInputs = [
+    lwt
+    gluten-lwt
+    h2
+  ];
+
+  meta = h2.meta // {
+    description = "Lwt support for h2";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f4a2e36d3668..b48159bcc67d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -668,6 +668,10 @@ let
 
     h2-eio = callPackage ../development/ocaml-modules/h2/eio.nix { };
 
+    h2-lwt = callPackage ../development/ocaml-modules/h2/lwt.nix { };
+
+    h2-lwt-unix = callPackage ../development/ocaml-modules/h2/lwt-unix.nix { };
+
     hack_parallel = callPackage ../development/ocaml-modules/hack_parallel { };
 
     hacl-star = callPackage ../development/ocaml-modules/hacl-star { };
