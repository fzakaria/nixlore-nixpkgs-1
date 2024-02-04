From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: add option to autologin once per boot
Date: Sun, 04 Feb 2024 15:35:12 +0000
Message-ID: <286310.rc1477345082@nixpkgs.nixlore.dev>
In-Reply-To: <286310.patch.ae48df3ebb08@nixpkgs.nixlore.dev>
References: <286310@nixpkgs.nixlore.dev> <286310.patch.ae48df3ebb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286310#discussion_r1477345082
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

I removed this thing to change the argv[0] because it wouldn't allow me to reuse gettyCmd in the script.
I don't understand why it would be required and removing it didn't (apparently) break anything.
