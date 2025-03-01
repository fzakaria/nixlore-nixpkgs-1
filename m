From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python3Packages.uwsgi-chunked: init at 0.1.8
Date: Sat, 01 Mar 2025 09:10:22 +0000
Message-ID: <386013.patch.81b5c727ae45@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/81b5c727ae45e651aa922c8801d58d4782d31f28
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 .../python-modules/uwsgi-chunked/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/uwsgi-chunked/default.nix

diff --git a/pkgs/development/python-modules/uwsgi-chunked/default.nix b/pkgs/development/python-modules/uwsgi-chunked/default.nix
new file mode 100644
index 000000000000..2bc2834d2f37
--- /dev/null
+++ b/pkgs/development/python-modules/uwsgi-chunked/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "uwsgi-chunked";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "btimby";
+    repo = "uwsgi-chunked";
+    tag = version;
+    hash = "sha256-5TNCnQhnT1gAblgs+AAW62HoNDPM54hpxgCnYl07j3I=";
+  };
+
+  build-system = [ setuptools ];
+
+  # requires running containers via docker
+  doCheck = false;
+
+  pythonImportsCheck = [ "uwsgi_chunked" ];
+
+  meta = {
+    description = "WSGI application wrapper that handles Transfer-Encoding: chunked";
+    homepage = "https://github.com/btimby/uwsgi-chunked";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29ae4073f6c1..4134555ea048 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18034,6 +18034,8 @@ self: super: with self; {
 
   uxsim = callPackage ../development/python-modules/uxsim { };
 
+  uwsgi-chunked = callPackage ../development/python-modules/uwsgi-chunked { };
+
   vaa = callPackage ../development/python-modules/vaa { };
 
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
