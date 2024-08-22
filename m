From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Thu, 22 Aug 2024 16:18:31 +0000
Message-ID: <335625.rc1727448899@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1724830564@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1724830564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1727448899
X-GitHub-Login: kai-tub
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

> Desktop entries [should use double quotes](https://specifications.freedesktop.org/desktop-entry-spec/latest/exec-variables.html)

I agree. But, there seems to be a bug in the way SDDM handles it.
If I add quotes to the `Exec` entry, it stops working (currently only tested in combination with `uwsm`).
It might have something to do with this line:

https://github.com/sddm/sddm/blob/4ec29a8bba033d475f197693fac6cb0c383a1da2/data/scripts/wayland-session#L49

I first thought that simply wrapping it in `"$@"` would fix it, but that seems to cause a different issue.
I am guessing that with the quotes around `$@`, it tries to interpret the entire command as a single command, and I get a 127 exit code.

I will take a closer look over the weekend.
