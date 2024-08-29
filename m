From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 16:19:37 +0000
Message-ID: <325541.rc1736630702@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735463231@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735463231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736630702
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +      ${python.pythonOnBuildForHost.interpreter} manage.py collectstatic --no-input
> +      ${python.pythonOnBuildForHost.interpreter} manage.py compress
> +    '';
> +
> +  dependencies = with python.pkgs; [
> +    aeidon
> +    ahocorasick-rs
> +    borgbackup

> This doesn't make any sense. Weblate doesn't use import borg. 

Oh it does: https://github.com/WeblateOrg/weblate/blob/weblate-5.7/weblate/utils/validators.py#L231
borgbackups python library is also explicitly listed as a dependency in their pyproject.toml, that's why I added it.

Though it looks like weblate indeed needs borgs executable in PATH, so I'll add that to the module.
