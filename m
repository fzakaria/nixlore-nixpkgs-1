From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Thu, 09 Oct 2025 16:24:13 +0000
Message-ID: <384207.rc2417315119@nixpkgs.nixlore.dev>
In-Reply-To: <384207.rc2415888584@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.rc2415888584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2417315119
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -244,8 +244,8 @@ let
>          cfg: ipcmd: variable: attribute:
>          if cfg.${attribute} == null then
>            ''
> -            if [ -n "${variable}" ]; then
> -              ${ipcmd} add "${variable}" dev "$ifaceHost"
> +            if [[ -n "''${${variable}-}" ]]; then

Oh, you're right! The original version passed the variable name with `$` in front of it, so it evaluated correctly. Done!
