From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: add option to autologin once per boot
Date: Mon, 22 Apr 2024 16:39:31 +0000
Message-ID: <286310.rc1575059348@nixpkgs.nixlore.dev>
In-Reply-To: <286310.rc1477345082@nixpkgs.nixlore.dev>
References: <286310@nixpkgs.nixlore.dev> <286310.rc1477345082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286310#discussion_r1575059348
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -7,14 +7,26 @@ let
> [...]
>      "--autologin" cfg.autologinUser
>    ] ++ optionals (cfg.loginOptions != null) [
>      "--login-options" cfg.loginOptions
>    ] ++ cfg.extraArgs;
>  
>    gettyCmd = args:
> -    "@${pkgs.util-linux}/sbin/agetty agetty ${escapeShellArgs baseArgs} ${args}";
> +    "${pkgs.util-linux}/sbin/agetty ${escapeShellArgs baseArgs} ${args}";

It looks like it, in that case the change is 100% harmless.
