From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: Add runtime dependencies
Date: Wed, 14 Feb 2024 04:48:48 +0000
Message-ID: <287978.rc1488877970@nixpkgs.nixlore.dev>
In-Reply-To: <287978.rc1485567115@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev> <287978.rc1485567115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978#discussion_r1488877970
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -55,6 +57,7 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
>      django-cors-headers
>      django-crispy-forms
>      django-crispy-bootstrap4
> +    django-debug-toolbar

If you apply the following diff, the application crashes with the same error as originally:

```patch
diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
index 66c85241dac1..39d28bb4aeb9 100644
--- a/pkgs/applications/misc/tandoor-recipes/default.nix
+++ b/pkgs/applications/misc/tandoor-recipes/default.nix
@@ -57,7 +57,6 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
     django-cors-headers
     django-crispy-forms
     django-crispy-bootstrap4
-    django-debug-toolbar
     django-hcaptcha
     django-js-reverse
     django-oauth-toolkit
@@ -158,7 +157,7 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
     tests = {
       inherit (nixosTests) tandoor-recipes;
       runTandoorRecipes = runCommand "run-${pname}" {} ''
-        ${tandoor-recipes}/bin/tandoor-recipes > $out
+        DEBUG=0 ${tandoor-recipes}/bin/tandoor-recipes > $out
       '';
       runManagePy = runCommand "run-${pname}" {} ''
         ${tandoor-recipes}/lib/tandoor-recipes/manage.py > $out
```

So I still think my change is valid.
