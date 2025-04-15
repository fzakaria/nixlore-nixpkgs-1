From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: relax more deps
Date: Tue, 15 Apr 2025 06:49:05 +0000
Message-ID: <398780.patch.a0a630e48e9b@nixpkgs.nixlore.dev>
In-Reply-To: <398780@nixpkgs.nixlore.dev>
References: <398780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398780/commits/a0a630e48e9bd0d0d2f613bc022ef79a1dff27a7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke after a python-updates run.
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 7cd092dadee2..8234e8ba8f12 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -160,8 +160,13 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "celery"
     "django-allauth"
+    "django-extensions"
     "drf-spectacular-sidecar"
+    "filelock"
+    "python-dotenv"
+    "rapidfuzz"
     # TODO: https://github.com/NixOS/nixpkgs/pull/373099
     "zxing-cpp"
   ];
