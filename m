From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/config/sysctl: set options from nested set, as they become available
Date: Sun, 06 Apr 2025 21:51:55 +0000
Message-ID: <392127.rc2030281357@nixpkgs.nixlore.dev>
In-Reply-To: <392127.rc2027520405@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev> <392127.rc2027520405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127#discussion_r2030281357
X-GitHub-Login: illdefined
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

What do you think about sticking with `systemd-sysctl` but supplying the values from a nested attribute set?
