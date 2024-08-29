From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 17:02:51 +0000
Message-ID: <325541.rc1736733209@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735463231@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735463231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736733209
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

> * borg _is_ imported in Weblate code
> 
> * it is explicitly required as a poetry dependency

I don't think that's a very smart decision on upstream's part because borgbackup's internal API might change at any point.
