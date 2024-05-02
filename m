From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python311Packages.uwsgi-chunked: init at 0.1.8
Date: Thu, 02 May 2024 23:21:53 +0000
Message-ID: <308647.patch.f2cfbd5f1e72@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/f2cfbd5f1e72fe1ea039cd08b4851c0e498c5b1b
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uwsgi-chunked/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/uwsgi-chunked/default.nix

diff --git a/pkgs/development/python-modules/uwsgi-chunked/default.nix b/pkgs/development/python-modules/uwsgi-chunked/default.nix
new file mode 100644
index 000000000000..68cccd9d8ee1
--- /dev/null
+++ b/pkgs/development/python-modules/uwsgi-chunked/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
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
+    rev = version;
+    hash = "sha256-5TNCnQhnT1gAblgs+AAW62HoNDPM54hpxgCnYl07j3I=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "uwsgi_chunked" ];
+
+  meta = with lib; {
+    description = "WSGI application wrapper that handles Transfer-Encoding: chunked";
+    homepage = "https://github.com/btimby/uwsgi-chunked/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64ab55c3913e..a4c84c8c5296 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16854,6 +16854,8 @@ self: super: with self; {
 
   uxsim = callPackage ../development/python-modules/uxsim { };
 
+  uwsgi-chunked = callPackage ../development/python-modules/uwsgi-chunked { };
+
   vaa = callPackage ../development/python-modules/vaa { };
 
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
