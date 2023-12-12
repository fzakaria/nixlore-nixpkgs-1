From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plasmahud: fix runtime errors and other cleanup
Date: Tue, 12 Dec 2023 19:43:02 +0000
Message-ID: <271479.rc1424497239@nixpkgs.nixlore.dev>
In-Reply-To: <271479.patch.55b7c924c496@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev> <271479.patch.55b7c924c496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479#discussion_r1424497239
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
> @@ -1,42 +1,54 @@
> [...]
> +    pygobject3
>      setproctitle
>      xlib
> -    pygobject3
> -    gobject-introspection
> -  ];
> -  format = "other";
> +  ]) ++ [ rofi ];

`with`-bindings never shadow `let`-bindings (and function arguments) so this is equivalent, and would remain so even if `python3.pkgs.rofi` was added: 
```nix

  propagatedBuildInputs = with python3.pkgs; [
    dbus-python
    pygobject3
    setproctitle
    xlib
    pygobject3
    gobject-introspection
    rofi
  ];
```
