From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] powerdns-admin: fix build
Date: Sun, 03 Dec 2023 23:19:50 +0000
Message-ID: <271945.patch.8ab32440fb31@nixpkgs.nixlore.dev>
In-Reply-To: <271945@nixpkgs.nixlore.dev>
References: <271945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271945/commits/8ab32440fb31d164b65a54e3d5ee0c9c83f938f1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build with updated flask.

(cherry picked from commit ec9f89a840e82ae930af77333ede0d3098105019)
---
 .../networking/powerdns-admin/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
index 1e89c1b2cb46..d029c9068023 100644
--- a/pkgs/applications/networking/powerdns-admin/default.nix
+++ b/pkgs/applications/networking/powerdns-admin/default.nix
@@ -19,6 +19,11 @@ let
     lima lxml passlib pyasn1 pytimeparse pyyaml jinja2 itsdangerous webcolors werkzeug zipp zxcvbn
   ];
 
+  all_post_patch = ''
+    # flask 2.3: 'Blueprint' object has no attribute 'before_app_first_request'
+    substituteInPlace powerdnsadmin/routes/index.py --replace '@index_bp.before_app_first_request' ""
+  '';
+
   assets = mkYarnPackage {
     inherit src version;
     packageJSON = ./package.json;
@@ -37,6 +42,7 @@ let
     nativeBuildInputs = pythonDeps;
     patchPhase = ''
       sed -i -r -e "s|'rcssmin',\s?'cssrewrite'|'rcssmin'|g" powerdnsadmin/assets.py
+      ${all_post_patch}
     '';
     buildPhase = ''
       # The build process expects the directory to be writable
@@ -95,6 +101,16 @@ in stdenv.mkDerivation {
     substituteInPlace powerdnsadmin/__init__.py --replace "sess = Session(app)" "app.config['SESSION_SQLALCHEMY'] = models.base.db; sess = Session(app)"
     # Routes creates session database tables, so it needs a context
     substituteInPlace powerdnsadmin/__init__.py --replace "routes.init_app(app)" "with app.app_context(): routes.init_app(app)"
+
+    # flask 2.3: 'Blueprint' object has no attribute 'before_app_first_request'
+    # Run code before app.run() instead
+    substituteInPlace run.py \
+      --replace 'from powerdnsadmin import create_app' 'from powerdnsadmin import create_app
+    from .powerdnsadmin.routes.index import register_modules' \
+      --replace 'app = create_app()' 'app = create_app()
+        with app.app_context():
+            register_modules()'
+    ${all_post_patch}
   '';
 
   installPhase = ''
