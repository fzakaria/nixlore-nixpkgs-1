From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backblaze-b2: don't print full binary path in help message
Date: Mon, 12 Feb 2024 09:51:22 +0000
Message-ID: <288256.patch.ced003cbf219@nixpkgs.nixlore.dev>
In-Reply-To: <288256@nixpkgs.nixlore.dev>
References: <288256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288256/commits/ced003cbf219e593ad22798fe7f70c1e0da85e24
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/backblaze-b2/default.nix |  4 ++++
 pkgs/development/tools/backblaze-b2/help.patch  | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/backblaze-b2/help.patch

diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
index e82c32940891..1d43830b16a3 100644
--- a/pkgs/development/tools/backblaze-b2/default.nix
+++ b/pkgs/development/tools/backblaze-b2/default.nix
@@ -14,6 +14,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-10c2zddALy7+CGxhjUC6tMLQcZ3WmLeRY1bNKWunAys=";
   };
 
+  patches = [
+    ./help.patch
+  ];
+
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace 'phx-class-registry==4.0.5' 'phx-class-registry'
diff --git a/pkgs/development/tools/backblaze-b2/help.patch b/pkgs/development/tools/backblaze-b2/help.patch
new file mode 100644
index 000000000000..ee74be2bf767
--- /dev/null
+++ b/pkgs/development/tools/backblaze-b2/help.patch
@@ -0,0 +1,13 @@
+diff --git a/b2/console_tool.py b/b2/console_tool.py
+index 2f99f56..3621229 100644
+--- a/b2/console_tool.py
++++ b/b2/console_tool.py
+@@ -4002,7 +4002,7 @@ class ConsoleTool:
+ 
+     def run_command(self, argv):
+         signal.signal(signal.SIGINT, keyboard_interrupt_handler)
+-        parser = B2.create_parser(name=argv[0])
++        parser = B2.create_parser(name=NAME)
+         AUTOCOMPLETE.cache_and_autocomplete(parser)
+         args = parser.parse_args(argv[1:])
+         self._setup_logging(args, argv)
