From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gluten-async: init at 0.5.2
Date: Fri, 20 Dec 2024 22:09:29 +0000
Message-ID: <366943.patch.052067c306b1@nixpkgs.nixlore.dev>
In-Reply-To: <366943@nixpkgs.nixlore.dev>
References: <366943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366943/commits/052067c306b130d12f6a67eef5d0153963874105
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gluten/async.nix            | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gluten/async.nix

diff --git a/pkgs/development/ocaml-modules/gluten/async.nix b/pkgs/development/ocaml-modules/gluten/async.nix
new file mode 100644
index 000000000000..b10c99f2d9a7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gluten/async.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  gluten,
+  async,
+  faraday-async,
+  core,
+}:
+
+buildDunePackage {
+  pname = "gluten-async";
+  inherit (gluten) src version;
+
+  propagatedBuildInputs = [
+    gluten
+    async
+    faraday-async
+    core
+  ];
+
+  meta = gluten.meta // {
+    description = "Async support for gluten";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 618e94b92721..95edbcf38f1e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -627,6 +627,7 @@ let
     gluon = callPackage ../development/ocaml-modules/gluon { };
 
     gluten = callPackage ../development/ocaml-modules/gluten { };
+    gluten-async = callPackage ../development/ocaml-modules/gluten/async.nix { };
     gluten-eio = callPackage ../development/ocaml-modules/gluten/eio.nix { };
     gluten-lwt = callPackage ../development/ocaml-modules/gluten/lwt.nix { };
     gluten-lwt-unix = callPackage ../development/ocaml-modules/gluten/lwt-unix.nix { };
