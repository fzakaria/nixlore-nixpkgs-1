From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sun, 05 May 2024 15:02:07 +0000
Message-ID: <307808.rc1590335909@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589858281@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589858281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1590335909
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,91 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.users.quickwit = {
> +      description = "Quickwit daemon user";
> +      isSystemUser = true;
> +      group = "quickwit";
> +    };
> +    users.groups.quickwit = {};
> +    system.activationScripts.makeQuickwitDir = ''

> Hum this is weird to me though it's called tmpfiles.

I find that weird, too.

[Systemd docs](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html) say this about it:

> `StateDirectory=`, `CacheDirectory=`, `LogsDirectory=`, and `ConfigurationDirectory=` should be used to create directories under `/var/lib/`, `/var/cache/`, `/var/log/`, and `/etc/`.
> `tmpfiles.d` should be used for files whose lifetime is independent of any service or requires more complicated configuration.

So indeed it seems like `StateDirectory=` would be better than both `tmpfiles` and `activationScripts`.
