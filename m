From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python311Packages.dj-stripe: init at 2.8.4
Date: Thu, 02 May 2024 23:21:48 +0000
Message-ID: <308647.patch.e9d1bb8bd8ea@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/e9d1bb8bd8ea3c0d4cc191905e588c66544644be
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dj-stripe/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/dj-stripe/default.nix

diff --git a/pkgs/development/python-modules/dj-stripe/default.nix b/pkgs/development/python-modules/dj-stripe/default.nix
new file mode 100644
index 000000000000..7bef7014e08c
--- /dev/null
+++ b/pkgs/development/python-modules/dj-stripe/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, django
+, stripe
+, mysqlclient
+, psycopg2
+}:
+
+buildPythonPackage rec {
+  pname = "dj-stripe";
+  version = "2.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dj-stripe";
+    repo = "dj-stripe";
+    rev = version;
+    hash = "sha256-uBJ1qaUADOPaZBDC+qlBLOz1qQVMT3JEN78eW4LbDbQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'stripe = ">=2.48.0,<5.0.0"' 'stripe = "*"'
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+    stripe
+  ];
+
+  passthru.optional-dependencies = {
+    mysql = [
+      mysqlclient
+    ];
+    postgres = [
+      psycopg2
+    ];
+  };
+
+  meta = {
+    description = "Dj-stripe automatically syncs your Stripe Data to your local database as pre-implemented Django Models allowing you to use the Django ORM, in your code, to work with the data making it easier and faster";
+    homepage = "https://github.com/dj-stripe/dj-stripe/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5945c9116903..cd68571ef4b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3471,6 +3471,8 @@ self: super: with self; {
 
   dj-static = callPackage ../development/python-modules/dj-static { };
 
+  dj-stripe = callPackage ../development/python-modules/dj-stripe { };
+
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
   dlib = callPackage ../development/python-modules/dlib {
