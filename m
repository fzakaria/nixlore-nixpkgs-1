From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Wed, 21 Aug 2024 20:25:09 +0000
Message-ID: <335625.rc1725714319@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1724830564@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1724830564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1725714319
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

> But I think we can also remove -N "${opts.prettyName}" since uwsm will read the name from the Name entry either way (if I understand the help output correctly) and I do not see a reason why it should only be prettyName and not prettyname (UWSM).

UWSM will not have access to desktop entry if its main argument (`"${opts.binPath}"`) is compositor's binary. In this case entry's relevant fields should be provided via `-N`, `-D`. If the main argument is another entry, then it will be parsed.
