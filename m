From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.androguard: update for networkx changes
Date: Sat, 27 Jul 2024 23:42:58 +0000
Message-ID: <330535.patch.5612d9441888@nixpkgs.nixlore.dev>
In-Reply-To: <330535@nixpkgs.nixlore.dev>
References: <330535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330535/commits/5612d9441888e47fa7e7ac6a28e8a4eb528bb7f3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/androguard/default.nix          |  4 ++++
 .../androguard/drop-removed-networkx-formats.patch | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index a34be1401ddc..b952e71ac7c6 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage rec {
     sha256 = "1aparxiq11y0hbvkayp92w684nyxyyx7mi0n1x6x51g5z6c58vmy";
   };
 
+  patches = [ ./drop-removed-networkx-formats.patch ];
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = lib.optionals withGui [ qt5.wrapQtAppsHook ];
@@ -59,6 +61,8 @@ buildPythonPackage rec {
       pydot
       pygments
     ]
+    ++ networkx.optional-dependencies.default
+    ++ networkx.optional-dependencies.extra
     ++ lib.optionals withGui [
       pyqt5
       pyperclip
diff --git a/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch b/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch
new file mode 100644
index 000000000000..214fbaa2dafd
--- /dev/null
+++ b/pkgs/development/python-modules/androguard/drop-removed-networkx-formats.patch
@@ -0,0 +1,14 @@
+diff --git a/androguard/cli/main.py b/androguard/cli/main.py
+index 13bc1d0ab7..a79b4fe5fa 100644
+--- a/androguard/cli/main.py
++++ b/androguard/cli/main.py
+@@ -110,9 +110,7 @@
+ 
+     write_methods = dict(gml=_write_gml,
+                          gexf=nx.write_gexf,
+-                         gpickle=nx.write_gpickle,
+                          graphml=nx.write_graphml,
+-                         yaml=nx.write_yaml,
+                          net=nx.write_pajek,
+                          )
+ 
