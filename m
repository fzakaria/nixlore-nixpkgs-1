From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 15:46:33 +0000
Message-ID: <309025.rc1763482132@nixpkgs.nixlore.dev>
In-Reply-To: <309025.rc1763178096@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev> <309025.rc1763178096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#discussion_r1763482132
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

Oy vey.  What's the proper way to get rich text into there?

PS: `mkOption` doesn't seem to have an affordance for it.  @NixOS/documentation-team, what's the proper way to document default values dependent on `stateVersion` ?
