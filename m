From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Wed, 21 Aug 2024 10:35:17 +0000
Message-ID: <335625.rc1724830564@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1724830564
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

This doesn't work for me with `sddm`.
After a few quick tests, it seems to be caused by the escaping of `"`.
But I think we can also remove `-N "${opts.prettyName}"` since `uwsm` will read the name from the `Name` entry either way (if I understand the help output correctly) and I do not see a reason why it should only be `prettyName` and not `prettyname (UWSM)`.
For the binPath, I am not sure if the `path` type already escapes the path. :thinking:
