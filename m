From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 15:52:40 +0000
Message-ID: <341963.rc1938522448@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1938519951@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1938519951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938522448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "django-registration";
> +  version = "5.1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
> +

> Nixpkgs currently has Python 3.14,

Oh, I didn't know we had it yet. It's ok keeping the upper bound then.
More generally, I discourage people from keeping the `disabled = pythonOlder "3.x";` where x is below the lowest of the two versions we support (3.12 currently).
