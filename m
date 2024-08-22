From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Thu, 22 Aug 2024 16:52:13 +0000
Message-ID: <335625.rc1727495049@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1724830564@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1724830564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1727495049
X-GitHub-Login: JohnRTitor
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

I was also having an issue with GDM.

It works if I type something like in the terminal
```shell
/nix/store/zn64gjhb383imvwhh73vdzqvxzvxw01w-uwsm-0.17.4/bin/uwsm start -S -N "Hyprland" -C "Hyprland compositor managed by UWSM" -- "/run/current-system/sw/bin/Hyprland"
```

but selecting the session from GDM and entering my password makes it unable to login.

I guess there could be a character limit in GDM? CC @jtojnar 

Removing -N and -C parameters makes it work on GDM.

```shell
/nix/store/zn64gjhb383imvwhh73vdzqvxzvxw01w-uwsm-0.17.4/bin/uwsm start -S -- "/run/current-system/sw/bin/Hyprland"
```

For SDDM issue: CC @K900, KDE maintainer
