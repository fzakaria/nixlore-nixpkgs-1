From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: allow removing settings
Date: Mon, 27 May 2024 00:48:56 +0000
Message-ID: <314889.rc1615372659@nixpkgs.nixlore.dev>
In-Reply-To: <314889.patch.3fe773a17452@nixpkgs.nixlore.dev>
References: <314889@nixpkgs.nixlore.dev> <314889.patch.3fe773a17452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314889#discussion_r1615372659
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -370,35 +372,35 @@ in
> [...]
>                description = ''
>                  Whether to allow X11 connections to be forwarded.
>                '';
>              };
>              PasswordAuthentication = mkOption {
> -              type = types.bool;
> +              type = types.nullOr types.bool;
>                default = true;

Since upstream's default (true, per https://manpages.debian.org/bullseye/openssh-server/sshd_config.5.en.html#PasswordAuthentication ) matches NixOS's default, could we remove this `default`, and have it be unset by default?

This has two benefits:
* keeps the responsibility of managing defaults/compatibility out of NixOS modules, where possible. If we choose to override defaults, then we can still do that, but we should do that judiciously. We should rely on upstreams unless we have good reason not to. They are better placed to evolve defaults, and inform users of potential breakages. (We *could* do this well via NixOS options, but doing it holistically is realistically too much for us to do.)
* keeps /etc/ssh/sshd_config small. Easier to audit, and easier for users such as yourself to use extraConfig without conflict.
