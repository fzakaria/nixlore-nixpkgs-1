From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dj-stripe: init at 2.8.4
Date: Sat, 27 Apr 2024 14:29:47 +0000
Message-ID: <307228.patch.13ef5775d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <307228@nixpkgs.nixlore.dev>
References: <307228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307228/commits/13ef5775d2ff3e21ab3a8de7f903651c91b3208a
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
index 000000000000..e6007e982791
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
+    hash = "sha256-SDbyPdr/KKX3s78tQNBhSOXd92C7w1WR2IDLMG2WanI=";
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
index 21d881d64262..3a8151fb4d71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3392,6 +3392,8 @@ self: super: with self; {
 
   dj-static = callPackage ../development/python-modules/dj-static { };
 
+  dj-stripe = callPackage ../development/python-modules/dj-stripe { };
+
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
   dlib = callPackage ../development/python-modules/dlib {
