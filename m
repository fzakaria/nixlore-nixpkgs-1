From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: init at 1.41, add module
Date: Tue, 29 Oct 2024 09:54:09 +0000
Message-ID: <342518.rc1820468567@nixpkgs.nixlore.dev>
In-Reply-To: <342518.rc1816914659@nixpkgs.nixlore.dev>
References: <342518@nixpkgs.nixlore.dev> <342518.rc1816914659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342518#discussion_r1820468567
X-GitHub-Login: erictapen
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

Yeah true, that's a pattern that I used to think would make sense, but it doesn't.
