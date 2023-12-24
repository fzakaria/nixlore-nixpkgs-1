From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pyload-ng: add declarative configuration patch
Date: Sun, 24 Dec 2023 21:33:53 +0000
Message-ID: <276547.patch.0ccbca274630@nixpkgs.nixlore.dev>
In-Reply-To: <276547@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547/commits/0ccbca2746300e182ed5b8a72753535556ff9f14
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, their configuration file is a home-grown format, and not
easy to parse through the usual UNIX tools.

So introduce this patch to make it possible to modify various
configuration options easily from the systemd service definition.
---
 .../pyload-ng/declarative-env-config.patch     | 18 ++++++++++++++++++
 .../networking/pyload-ng/default.nix           |  3 +++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/networking/pyload-ng/declarative-env-config.patch

diff --git a/pkgs/applications/networking/pyload-ng/declarative-env-config.patch b/pkgs/applications/networking/pyload-ng/declarative-env-config.patch
new file mode 100644
index 000000000000..42f89ee485cb
--- /dev/null
+++ b/pkgs/applications/networking/pyload-ng/declarative-env-config.patch
@@ -0,0 +1,18 @@
+diff --git a/src/pyload/core/__init__.py b/src/pyload/core/__init__.py
+index 4324fc700..5d915a85e 100644
+--- a/src/pyload/core/__init__.py
++++ b/src/pyload/core/__init__.py
+@@ -128,6 +128,13 @@ class Core:
+         else:
+             self._debug = max(0, int(debug))
+
++        # Allow setting any option declaratively, for the NixOS module
++        for env, value in os.environ.items():
++            if not env.startswith("PYLOAD__"):
++                continue
++            section, opt = env.removeprefix("PYLOAD__").lower().split("__")
++            self.config.set(section, opt, value)
++
+         # If no argument set, read storage dir from config file,
+         # otherwise save setting to config dir
+         if storagedir is None:
diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
index aa2a0bd592e4..eb0b6af94efe 100644
--- a/pkgs/applications/networking/pyload-ng/default.nix
+++ b/pkgs/applications/networking/pyload-ng/default.nix
@@ -13,6 +13,9 @@ python3.pkgs.buildPythonApplication rec {
   patches = [
     # Makes it possible to change the default username/password in the module
     ./declarative-default-user.patch
+    # Makes it possible to change the configuration through environment variables
+    # in the NixOS module (aimed mostly at listen address/port)
+    ./declarative-env-config.patch
   ];
 
   postPatch = ''
