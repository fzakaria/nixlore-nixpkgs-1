From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Fri, 01 Aug 2025 19:38:52 +0000
Message-ID: <413335.c3145585782@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#issuecomment-3145585782
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting this package started. I tried using this to move my current docker-based umap installation over to NixOS and I had to make the following changes to get the ASGI service working under uvicorn.



```
diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index 330147888f42..f21c3a37b815 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  umap,
 }:
 let
   python = python3.override {
@@ -35,13 +36,18 @@ python.pkgs.buildPythonApplication rec {
     django-agnocomplete
     django-environ
     django-probes
+    django-storages
     pillow
     psycopg
+    pydantic
     rcssmin
+    redis
     requests
     rjsmin
+    six
     social-auth-app-django
     social-auth-core
+    websockets
   ];

   pythonRelaxDeps = [
@@ -86,6 +92,10 @@ python.pkgs.buildPythonApplication rec {
   #    ];
   #  };

+  passthru = {
+    pythonPath = "${umap}/${python.sitePackages}:${python.pkgs.makePythonPath dependencies}";
+  };
+
   meta = {
     description = "UMap lets you create maps with OpenStreetMap layers in a minute and embed them in your site";
     homepage = "https://github.com/umap-project/umap/";
```

With those changes, I was able to use the following to start umap up as a systemd service:

```
export PYTHONPATH=${pkgs.umap.pythonPath}
${lib.getExe pkgs.python3Packages.uvicorn} --proxy-headers --host ::1 --port 3111 umap.asgi:application
```
