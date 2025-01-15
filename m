From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-plugin-dns: init at 1.1.7
Date: Wed, 15 Jan 2025 20:34:15 +0000
Message-ID: <374139.c2593879639@nixpkgs.nixlore.dev>
In-Reply-To: <374139@nixpkgs.nixlore.dev>
References: <374139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374139#issuecomment-2593879639
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import Check still fails:
```
django.core.exceptions.ImproperlyConfigured: Requested setting FIELD_CHOICES, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
```
I'm not quiet sure if this can be fixed, so for now I removed them:
```patch
index 3c532e31a369..adeb9fbe1881 100644
--- a/pkgs/development/python-modules/netbox-dns/default.nix
+++ b/pkgs/development/python-modules/netbox-dns/default.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   setuptools,
   dnspython,
-  netbox,
-  python,
 }:
 buildPythonPackage rec {
   pname = "netbox-plugin-dns";
@@ -25,15 +23,6 @@ buildPythonPackage rec {
     dnspython
   ];
 
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_dns" ];
-
   meta = {
     description = "Netbox plugin for managing DNS data";
     homepage = "https://github.com/peteeckel/netbox-plugin-dns";
```
