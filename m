From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.httpun-ws-lwt: init at 0.2.0
Date: Fri, 20 Dec 2024 22:53:01 +0000
Message-ID: <366950.patch.18a8d8b4d8fc@nixpkgs.nixlore.dev>
In-Reply-To: <366950@nixpkgs.nixlore.dev>
References: <366950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366950/commits/18a8d8b4d8fcdb980070db5990963db95025e609
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/httpun-ws/lwt.nix           | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/httpun-ws/lwt.nix

diff --git a/pkgs/development/ocaml-modules/httpun-ws/lwt.nix b/pkgs/development/ocaml-modules/httpun-ws/lwt.nix
new file mode 100644
index 000000000000..e1f604d633cd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpun-ws/lwt.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildDunePackage,
+  lwt,
+  digestif,
+  httpun-ws,
+  gluten-lwt,
+}:
+
+buildDunePackage {
+  pname = "httpun-ws-lwt";
+
+  inherit (httpun-ws) src version;
+
+  propagatedBuildInputs = [
+    httpun-ws
+    lwt
+    digestif
+    gluten-lwt
+  ];
+
+  doCheck = true;
+
+  meta = httpun-ws.meta // {
+    description = "Lwt support for httpun-ws";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1eb7e48874fd..38a06ba1011e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -705,6 +705,7 @@ let
 
     httpun-ws = callPackage ../development/ocaml-modules/httpun-ws { };
 
+    httpun-ws-lwt = callPackage ../development/ocaml-modules/httpun-ws/lwt.nix { };
     hxd = callPackage ../development/ocaml-modules/hxd { };
 
     ### I ###
