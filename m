From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 16:36:50 +0000
Message-ID: <325541.rc1736670633@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735463231@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735463231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736670633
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

Can you please address my points?

- borg *is* imported in Weblate code
- it is explicitly required as a poetry dependency
- Not mentioned before, but Weblate literally fails to build when I remove borgbackup from dependencies

So is using `(toPythonModule borgbackup)` in dependencies a solution you can live with?

Also I'm not going to patch the source file. Weblate requires borgbackup to be available, so I'll provide it there: Both in the wrapper args and in the systemd service path. Otherwise this is going to break easily in the future when they call the executable in a second place.
