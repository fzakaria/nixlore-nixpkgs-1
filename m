From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pytest-alembic: init at 0.11.1
Date: Sat, 07 Sep 2024 16:54:08 +0000
Message-ID: <340339.patch.09a1edcea532@nixpkgs.nixlore.dev>
In-Reply-To: <340339@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339/commits/09a1edcea53260f120d47813ca1ab63aa91b04e3
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Abdullah Imad <me@imad.nyc>
Co-authored-by: Alberto Merino <amerinor01@gmail.com>
Co-authored-by: Enric Morales <me@enric.me>
Co-authored-by: Jack Leightcap <jack@leightcap.com>
Co-authored-by: Roland Coeurjoly <rolandcoeurjoly@gmail.com>
---
 .../python-modules/pytest-alembic/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-alembic/default.nix

diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
new file mode 100644
index 000000000000..9a3d8d37f804
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-alembic/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  alembic,
+  pytest,
+  sqlalchemy,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-alembic";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "schireson";
+    repo = "pytest-alembic";
+    rev = "v${version}";
+    hash = "sha256-A+Nl+DAK8uhC3iOgS1i6x/nj9BJ0My3lpft+pRdoab8=";
+  };
+  pyproject = true;
+  nativeBuildInputs = [ poetry-core ];
+  dependencies = [
+    alembic
+    pytest
+    sqlalchemy
+  ];
+
+  meta = with lib; {
+    description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations.";
+    homepage = "https://github.com/schireson/pytest-alembic";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rcoeurjoly ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5c0c13f76b7..985c068dfb6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12243,6 +12243,8 @@ self: super: with self; {
 
   pytest-aiohttp = callPackage ../development/python-modules/pytest-aiohttp { };
 
+  pytest-alembic = callPackage ../development/python-modules/pytest-alembic { };
+
   pytest-annotate = callPackage ../development/python-modules/pytest-annotate { };
 
   pytest-ansible = callPackage ../development/python-modules/pytest-ansible { };
