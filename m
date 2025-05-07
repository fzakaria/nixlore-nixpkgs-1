From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weblate: relax version constraints for django-otp-webauthn
Date: Wed, 07 May 2025 18:06:35 +0000
Message-ID: <404999.patch.bbb6631f74ee@nixpkgs.nixlore.dev>
In-Reply-To: <404999@nixpkgs.nixlore.dev>
References: <404999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404999/commits/bbb6631f74ee58d7740d47e17a57fbaaa5bcdc6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 063db429efef..f3a0ca6da426 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -148,6 +148,8 @@ python.pkgs.buildPythonApplication rec {
     ++ drf-spectacular.optional-dependencies.sidecar
     ++ drf-standardized-errors.optional-dependencies.openapi;
 
+  pythonRelaxDeps = [ "django-otp-webauthn" ];
+
   optional-dependencies = {
     postgres = with python.pkgs; [ psycopg ];
   };
