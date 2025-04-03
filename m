From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/config/sysctl: set options from nested set, as they become available
Date: Thu, 03 Apr 2025 18:15:10 +0000
Message-ID: <392127.rc2027520405@nixpkgs.nixlore.dev>
In-Reply-To: <392127.patch.6272c1b14e5a@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev> <392127.patch.6272c1b14e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127#discussion_r2027520405
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -1,85 +1,634 @@
> [...]
> +    };
>    };
> 
>    config = {
> +    systemd = {
> +      paths =
> +        {
> +          "nixos-sysctl@" = {

I'm not a fan of rolling our own solution here. `sysctl.d` already [documents](https://www.freedesktop.org/software/systemd/man/latest/sysctl.d.html#id-1.8.3) on how to use a combination of udev rules to re-invoke `systemd-sysctl` with a (prefix-based) subset of sysctl keys. Deviating even further from the upstream recommended way of doing this isn't something I'm feeling comfortable about.

What about we switch the approach to use systemd-sysctl, and re-invoke it whenever our sysctl config changes? I assume us not doing this yet was the reason for using tmpfiles in first place.

For the few cases where (for example) network interfaces appearing late is an issue, we can refer to the systemd udev example, and users manually adding it.
