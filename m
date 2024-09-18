From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Wed, 18 Sep 2024 11:25:18 +0000
Message-ID: <309025.rc1764880371@nixpkgs.nixlore.dev>
In-Reply-To: <309025.rc1763178096@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev> <309025.rc1763178096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#discussion_r1764880371
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -302,7 +302,8 @@ in
>  
>        authorizedKeysInHomedir = lib.mkOption {
>          type = lib.types.bool;
> -        default = true;
> +        default = lib.versionOlder config.system.stateVersion "24.11";
> +        defaultText = "`false` unless [](#opt-system.stateVersion) is 24.05 or older";

I had forgotten `lib.literalMD` is still a thing and needed in some places; it looks correct in the rendered manual now.

Thanks again!  :heart:
