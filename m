From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Thu, 22 Aug 2024 20:53:36 +0000
Message-ID: <335625.rc1727799376@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1724830564@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1724830564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1727799376
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,129 @@
> [...]
> +    opts:
> +    (pkgs.writeTextFile {
> +      name = "${opts.name}-uwsm";
> +      text = ''
> +        [Desktop Entry]
> +        Name=${opts.prettyName} (UWSM)
> +        Comment=${opts.comment}
> +        Exec=${lib.getExe cfg.package} start -S -F -N "${opts.prettyName}" -- "${opts.binPath}"

> I first thought that simply wrapping it in "$@" would fix it, but that seems to cause a different issue.
I am guessing that with the quotes around $@, it tries to interpret the entire command as a single command, and I get a 127 exit code.

`"$@"` is The correct way to pass argument array as is. If it is lumped in one arg, it happened before this point.
