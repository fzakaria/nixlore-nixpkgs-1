From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.httpun-lwt-unix: init at 0.2.0
Date: Thu, 06 Feb 2025 06:23:33 +0000
Message-ID: <379767.patch.e2e8a4c91a1c@nixpkgs.nixlore.dev>
In-Reply-To: <379767@nixpkgs.nixlore.dev>
References: <379767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379767/commits/e2e8a4c91a1cc69c9afff1822ec8148eaef62269
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/httpun/lwt-unix.nix         | 20 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/httpun/lwt-unix.nix

diff --git a/pkgs/development/ocaml-modules/httpun/lwt-unix.nix b/pkgs/development/ocaml-modules/httpun/lwt-unix.nix
new file mode 100644
index 000000000000..3e56ca768532
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpun/lwt-unix.nix
@@ -0,0 +1,20 @@
+{
+  buildDunePackage,
+  httpun-lwt,
+  gluten-lwt-unix,
+}:
+
+buildDunePackage {
+  pname = "httpun-lwt-unix";
+
+  inherit (httpun-lwt) version src;
+
+  propagatedBuildInputs = [
+    httpun-lwt
+    gluten-lwt-unix
+  ];
+
+  meta = httpun-lwt.meta // {
+    description = "Lwt + Unix support for httpun";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fb7bfc976099..e6d46ccf8ddf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -711,6 +711,8 @@ let
 
     httpun-lwt = callPackage ../development/ocaml-modules/httpun/lwt.nix { };
 
+    httpun-lwt-unix = callPackage ../development/ocaml-modules/httpun/lwt-unix.nix { };
+
     httpun-types = callPackage ../development/ocaml-modules/httpun/types.nix { };
 
     httpun-ws = callPackage ../development/ocaml-modules/httpun-ws { };
