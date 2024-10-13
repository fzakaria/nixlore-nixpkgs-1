From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 16:00:42 +0000
Message-ID: <348193.rc1798427749@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798427749
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +        };
> +
> +        systemd = {
> +          packages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {

Okay, so i get that this basically maps 1:1 onto [my own `niri-flake-polkit.service`](https://github.com/sodiboo/niri-flake/blob/0a50b261ac5b6cdcc8eb7921a4f022c92b29d1ab/flake.nix#L509-L521), but is this really suitable for nixpkgs? No other compositor has anything similar, from what i can tell.

Additionally, this service always felt like a hack in my flake, and we've felt the jank for months

- https://github.com/sodiboo/niri-flake/issues/348

It's still janky. I think it works, barely, since i haven't heard many complaints about it in a while, and "it" is loosely defined here as general service lifecycle management, which *was previously negatively influenced by this service*. But i'm scared to close the related issues. Because i know the root causes aren't fundamentally fixed. It's all just held together by duct tape and hot glue.

Are you confident that this works smoothly? I'd love for several people to test this on their own systems, and report any potential issues. My own systems *barely* work. My laptop still has intermittent issues related to service lifecycles, which have generally been caused by this service's ancestor.
