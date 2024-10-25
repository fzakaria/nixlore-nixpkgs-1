From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: init at 1.41, add module
Date: Fri, 25 Oct 2024 15:23:36 +0000
Message-ID: <342518.rc1816914659@nixpkgs.nixlore.dev>
In-Reply-To: <342518.patch.f9339a82a457@nixpkgs.nixlore.dev>
References: <342518@nixpkgs.nixlore.dev> <342518.patch.f9339a82a457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342518#discussion_r1816914659
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
> @@ -0,0 +1,166 @@
> [...]
> +        Type = "notify";
> +        NotifyAccess = "all";
> +        ExecStart =
> +          let
> +            gunicorn = python.pkgs.gunicorn.overridePythonAttrs (old: {
> +              # Allows Gunicorn to set a meaningful process name
> +              dependencies = (old.dependencies or [ ]) ++ old.optional-dependencies.setproctitle;
> +            });

I am also a little skeptical about this. Maybe you can just add `optional-dependencies.setproctitle` to `pythonEnv`?
