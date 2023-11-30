From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 1.17.4 -> 2.0.1
Date: Thu, 30 Nov 2023 08:47:58 +0000
Message-ID: <271025.rc1410340046@nixpkgs.nixlore.dev>
In-Reply-To: <271025.patch.496167b6324e@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev> <271025.patch.496167b6324e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025#discussion_r1410340046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, python-dateutil
> +, dj-database-url
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-auditlog";
> +  version = "2.2.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please use `pyproject = true;` instead?
If we set `format = "setuptools";`, it is built with the legacy way.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
