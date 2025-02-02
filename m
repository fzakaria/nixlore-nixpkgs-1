From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-registration: init at 5.1.0
Date: Sun, 02 Feb 2025 21:51:56 +0000
Message-ID: <378904.rc1938588730@nixpkgs.nixlore.dev>
In-Reply-To: <378904.rc1938588405@nixpkgs.nixlore.dev>
References: <378904@nixpkgs.nixlore.dev> <378904.rc1938588405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378904#discussion_r1938588730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-registration";
> +  version = "5.1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";

Perhaps you wanted `pythonAtLeast "3.14"`? (`pythonOlder` is <, `pythonAtLeast` is >=)
