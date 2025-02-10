From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolmen_lsp: init at 0.10
Date: Mon, 10 Feb 2025 03:38:50 +0000
Message-ID: <380805.patch.e4a61bdfc88e@nixpkgs.nixlore.dev>
In-Reply-To: <380805@nixpkgs.nixlore.dev>
References: <380805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380805/commits/e4a61bdfc88e6903132fd9f4a7db1e7046ae0b0d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dolmen/linol-lwt-6.patch    | 43 +++++++++++++++++++
 pkgs/development/ocaml-modules/dolmen/lsp.nix | 34 +++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dolmen/linol-lwt-6.patch
 create mode 100644 pkgs/development/ocaml-modules/dolmen/lsp.nix

diff --git a/pkgs/development/ocaml-modules/dolmen/linol-lwt-6.patch b/pkgs/development/ocaml-modules/dolmen/linol-lwt-6.patch
new file mode 100644
index 000000000000..b92bfa46cd66
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dolmen/linol-lwt-6.patch
@@ -0,0 +1,43 @@
+diff --git a/src/lsp/main.ml b/src/lsp/main.ml
+index 8d6fc760..b52dd25c 100644
+--- a/src/lsp/main.ml
++++ b/src/lsp/main.ml
+@@ -3,7 +3,7 @@
+ 
+ let run () =
+   let s = new Server.dolmen_lsp_server in
+-  let server = Linol_lwt.Jsonrpc2.create_stdio s in
++  let server = Linol_lwt.Jsonrpc2.create_stdio ~env:() s in
+   let task = Linol_lwt.Jsonrpc2.run server in
+   match Linol_lwt.run task with
+   | () -> ()
+diff --git a/src/lsp/server.ml b/src/lsp/server.ml
+index e895cc6a..c9a3f237 100644
+--- a/src/lsp/server.ml
++++ b/src/lsp/server.ml
+@@ -44,6 +44,8 @@ class dolmen_lsp_server =
+   object(self)
+     inherit Linol_lwt.Jsonrpc2.server
+ 
++    method spawn_query_handler _ = ()
++
+     (* one env per document *)
+     val buffers: (Lsp.Types.DocumentUri.t, State.t) Hashtbl.t = Hashtbl.create 32
+ 
+@@ -55,14 +57,14 @@ class dolmen_lsp_server =
+       let change = Lsp.Types.TextDocumentSyncKind.Incremental in
+       (* Lsp.Types.TextDocumentSyncKind.Full *)
+       Lsp.Types.TextDocumentSyncOptions.create ~openClose:true ~change
+-        ~save:(Lsp.Types.SaveOptions.create ~includeText:false ())
++        ~save:(`SaveOptions (Lsp.Types.SaveOptions.create ~includeText:false ()))
+         ()
+ 
+     method private _on_doc
+         ~(notify_back:Linol_lwt.Jsonrpc2.notify_back)
+         (uri:Lsp.Types.DocumentUri.t) (contents:string) =
+       (* TODO: unescape uri/translate it to a correct path ? *)
+-      match Loop.process prelude (preprocess_uri uri) (Some contents) with
++      match Loop.process prelude (preprocess_uri (Lsp.Types.DocumentUri.to_string uri)) (Some contents) with
+       | Ok state ->
+         let diags = State.get State.diagnostics state in
+         Hashtbl.replace buffers uri state;
diff --git a/pkgs/development/ocaml-modules/dolmen/lsp.nix b/pkgs/development/ocaml-modules/dolmen/lsp.nix
new file mode 100644
index 000000000000..5d92bd1278ed
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dolmen/lsp.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildDunePackage,
+  dolmen,
+  dolmen_loop,
+  dolmen_type,
+  linol,
+  linol-lwt,
+  logs,
+# lsp, # transitive dependency from linol
+}:
+
+buildDunePackage {
+  pname = "dolmen_lsp";
+  inherit (dolmen) src version;
+
+  patches = [ ./linol-lwt-6.patch ];
+
+  buildInputs = [
+    dolmen
+    dolmen_loop
+    dolmen_type
+    linol
+    linol-lwt
+    logs
+    # lsp # transitive dependency from linol
+  ];
+
+  meta = dolmen.meta // {
+    description = "A LSP server for automated deduction languages";
+    mainProgram = "dolmenls";
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 19d7a829fc29..7c216103317c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -361,6 +361,8 @@ let
 
     dolmen_loop =  callPackage ../development/ocaml-modules/dolmen/loop.nix { };
 
+    dolmen_lsp =  callPackage ../development/ocaml-modules/dolmen/lsp.nix { };
+
     dolmen_type =  callPackage ../development/ocaml-modules/dolmen/type.nix { };
 
     dolog = callPackage ../development/ocaml-modules/dolog { };
