From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python312Packages.steam: init at 1.4.4
Date: Tue, 10 Sep 2024 20:28:39 +0000
Message-ID: <341095.patch.294ee03f314b@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095/commits/294ee03f314b016ab3e5436c2a42fee0b17865a2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steam/default.nix          | 59 +++++++++++++++++++
 .../steam/whydoesthisneedfixing.patch         | 14 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/steam/default.nix
 create mode 100644 pkgs/development/python-modules/steam/whydoesthisneedfixing.patch

diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
new file mode 100644
index 000000000000..977540cbdcfa
--- /dev/null
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  six,
+  pycryptodomex,
+  requests,
+  vdf,
+  gevent,
+  gevent-eventemitter,
+  protobuf,
+  cachetools,
+}:
+
+buildPythonPackage rec {
+  pname = "steam";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steam";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OY04GsX3KMPvpsQl8sUurzFyJu+JKpES8B0iD6Z5uyw=";
+  };
+
+  patches = [
+    # https://github.com/ValvePython/steam/pull/466
+    /*
+      (fetchpatch {
+        url = "https://github.com/ValvePython/steam/commit/e313e05d03cfbb9413cfb279a4a14fa55d0b3c4e.patch";
+        hash = "sha256-y1LMwsnMXTVI8RsH07gSNQyKJfubDR+KYAkC8aHIYKw=";
+      })
+    */
+    # TypeError: int() argument must be a string, a bytes-like object or a real number, not 'dict'
+    ./whydoesthisneedfixing.patch
+  ];
+
+  build-system = [ setuptools ];
+  dependencies = [
+    six
+    pycryptodomex
+    requests
+    vdf
+    gevent
+    protobuf
+    gevent-eventemitter
+    cachetools
+  ];
+
+  meta = {
+    description = "Python package for interacting with Steam";
+    homepage = "https://steam.readthedocs.io/en/stable/"; # setup.py links to GitHub, but GitHub links to ReadTheDocs
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/development/python-modules/steam/whydoesthisneedfixing.patch b/pkgs/development/python-modules/steam/whydoesthisneedfixing.patch
new file mode 100644
index 000000000000..2beeebfa3ea2
--- /dev/null
+++ b/pkgs/development/python-modules/steam/whydoesthisneedfixing.patch
@@ -0,0 +1,14 @@
+diff --git a/steam/client/cdn.py b/steam/client/cdn.py
+index dbd09ab..3762653 100644
+--- a/steam/client/cdn.py
++++ b/steam/client/cdn.py
+@@ -836,6 +836,9 @@ class CDNClient(object):
+             else:
+                 manifest_gid = depot_info.get('manifests', {}).get(branch)
+ 
++            if type(manifest_gid) == dict:
++                manifest_gid = manifest_gid.get('gid')
++
+             if manifest_gid is not None:
+                 tasks.append(
+                     self.gpool.spawn(
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 048a7c07e70c..e52e81258c0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15209,6 +15209,8 @@ self: super: with self; {
 
   stdlibs = callPackage ../development/python-modules/stdlibs { };
 
+  steam = callPackage ../development/python-modules/steam { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steamship = callPackage ../development/python-modules/steamship { };
