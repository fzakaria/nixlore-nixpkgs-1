From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.recursivenodes: init at 0.3.0
Date: Sun, 04 May 2025 10:30:11 +0000
Message-ID: <403090.r2813424757@nixpkgs.nixlore.dev>
In-Reply-To: <403090@nixpkgs.nixlore.dev>
References: <403090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403090#pullrequestreview-2813424757
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great work!

Here a small (optional) suggestion to improve maintenance for reviewers: adding a simple passthru tests showcasing the library at work. Of course, this is not a blocker nor requirement! This is the example from the documentation:

![image](https://github.com/user-attachments/assets/02f612c7-4104-495b-b023-f581741cb8a3)

```diff
diff --git a/pkgs/development/python-modules/recursivenodes/default.nix b/pkgs/development/python-modules/recursivenodes/default.nix
index 8194aeb0e48b..8882476ed694 100644
--- a/pkgs/development/python-modules/recursivenodes/default.nix
+++ b/pkgs/development/python-modules/recursivenodes/default.nix
@@ -5,6 +5,9 @@
   setuptools,
   numpy,
   pytestCheckHook,
+  writers,
+  recursivenodes,
+  matplotlib
 }:
 
 buildPythonPackage rec {
@@ -29,6 +32,16 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  passthru.tests = {
+    simple-plot = writers.writePython3 "simple-plot" {
+      doCheck = false;
+      libraries = [
+        recursivenodes
+        matplotlib
+      ];
+    } (builtins.readFile ./simple-plot.py);
+  };
+
   meta = {
     homepage = "https://tisaac.gitlab.io/recursivenodes/";
     downloadPage = "https://gitlab.com/tisaac/recursivenodes";
diff --git a/pkgs/development/python-modules/recursivenodes/simple-plot.py b/pkgs/development/python-modules/recursivenodes/simple-plot.py
new file mode 100644
index 000000000000..8ffbcf8cd141
--- /dev/null
+++ b/pkgs/development/python-modules/recursivenodes/simple-plot.py
@@ -0,0 +1,14 @@
+# https://tisaac.gitlab.io/recursivenodes/
+
+import matplotlib.pyplot as plt
+from recursivenodes import recursive_nodes
+
+nodes_equi = recursive_nodes(2, 4, family='equi', domain='equilateral')
+nodes_lgl = recursive_nodes(2, 4, domain='equilateral')
+
+plt.scatter(nodes_lgl[:,0], nodes_lgl[:,1], marker='o', label='recursive LGL')
+plt.scatter(nodes_equi[:,0], nodes_equi[:,1], marker='^', label='equispaced')
+
+plt.gca().set_aspect('equal')
+plt.legend()
+plt.show()
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
