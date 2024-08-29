From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 16:45:57 +0000
Message-ID: <325541.rc1736693770@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735463231@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735463231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736693770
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

> So is using `(toPythonModule borgbackup)` in dependencies a solution you can live with?

Yes. But don't forget to override Python.
