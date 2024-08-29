From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 01:44:08 +0000
Message-ID: <325541.rc1735463231@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1735463231
X-GitHub-Login: dotlambda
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

This doesn't make any sense. Weblate doesn't use `import borg`. You should either use `makeWrapper` to prefix `$PATH` or hardcode the path to the executable in https://github.com/WeblateOrg/weblate/blob/weblate-5.7/weblate/utils/backup.py#L85
