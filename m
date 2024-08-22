From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Thu, 22 Aug 2024 05:41:08 +0000
Message-ID: <335625.rc1726370756@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1724830564@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1724830564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1726370756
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

:facepalm: Yeah, true. Sorry for the confusion.
Without the `"` it does work for me, but if we want to add the pretty name, we need `"` or `'` due to the space. I will have to take a closer look at the sddm related bits to understand what is happening.
