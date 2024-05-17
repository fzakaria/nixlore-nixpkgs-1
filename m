From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 14:23:17 +0000
Message-ID: <287236.rc1605098286@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1605098286
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
> +                  - systemd service name,
> +                  - hardened user name and group,
> +                  - [systemd `*Directory=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) names,
> +                  - desktop application identification,
> +                '';
> +              };
> +
> +              interface = mkOption {

Interfaces names have a maximum length of 15 characters on linux. Since the default `netbird-${name}` is already quite long and only leaves 7 characters for the $name, can we add an assertion that this limit isn't exceeded? Maybe it would also be better to choose a shorter default prefix.
