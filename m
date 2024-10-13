From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 16:03:27 +0000
Message-ID: <348193.rc1798429427@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798429427
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          packages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {
> +            description = "Niri PolicyKit Authentication Agent";
> +            partOf = [ "graphical-session.target" ];
> +            wantedBy = [ "niri.service" ];

i'm pretty sure we need an `After=` bound here

- https://github.com/sodiboo/niri-flake/issues/509#issuecomment-2356588483

```suggestion
            wantedBy = [ "niri.service" ];
            after = [ "niri.service" ];
```

i still don't fully understand why. but somehow, that fixes some Flatpak issues.

ugh. graphical session management on systemd+nixos+wayland is just... painful.
