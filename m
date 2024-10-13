From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 16:11:22 +0000
Message-ID: <348193.rc1798433914@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798433914
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {
> +            description = "Niri PolicyKit Authentication Agent";
> +            partOf = [ "graphical-session.target" ];
> +            wantedBy = [ "niri.service" ];
> +            serviceConfig = {
> +              Type = "simple";

Shouldn't this be `Type=dbus`?
```suggestion
              Type = "dbus";
```

My flake doesn't define its equivalent service as dbus, simply because i didn't know it existed. But you define the `BusName=` attribute, which i also didn't know existed, [but it seems to pair with `Type=dbus`](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#id-1.10.6), and that seems much more fitting than `Type=simple`.

What difference would that make practically? (genuine open question; i haven't tested with it and i have no idea, it seems "better" semantically but does that translate to any actual benefit? does it magically fix all the jank i've mentioned above?)
