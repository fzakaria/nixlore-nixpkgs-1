From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] paperless-ngx: drop django-allauth override
Date: Fri, 17 Jan 2025 23:41:54 +0000
Message-ID: <374674.patch.a395ac20c640@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674/commits/a395ac20c640a5762a33ab033e7ce85c0a692e5e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 210de21f32e5..a013bc8f608d 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -45,23 +45,6 @@ let
     packageOverrides = final: prev: {
       django = prev.django_5;
 
-      # TODO: drop after https://github.com/NixOS/nixpkgs/pull/306556 or similar got merged
-      django-allauth = prev.django-allauth.overridePythonAttrs (
-        { src, nativeCheckInputs, ... }:
-        let
-          version = "65.0.2";
-        in
-        {
-          inherit version;
-          src = src.override {
-            tag = version;
-            hash = "sha256-GvYdExkNuySrg8ERnWOJxucFe5HVdPAcHfRNeqiVS7M=";
-          };
-
-          nativeCheckInputs = nativeCheckInputs ++ [ prev.fido2 ];
-        }
-      );
-
       django-extensions = prev.django-extensions.overridePythonAttrs (_: {
         # fails with: TypeError: 'class Meta' got invalid attribute(s): index_together
         # probably because of django_5 but it is the latest version available and used like that in paperless-ngx
@@ -232,6 +215,7 @@ python.pkgs.buildPythonApplication rec {
       whoosh
       zxing-cpp
     ]
+    ++ django-allauth.optional-dependencies.socialaccount
     ++ redis.optional-dependencies.hiredis
     ++ uvicorn.optional-dependencies.standard;
 
