From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Thu, 09 Oct 2025 08:03:16 +0000
Message-ID: <384207.rc2415911880@nixpkgs.nixlore.dev>
In-Reply-To: <384207.rc2415888584@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.rc2415888584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2415911880
X-GitHub-Login: jbgi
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

ah, nevermind, that was done in the following commit. Could you squash this commit with the following commit? as I think "Fix indirect variable reference" is not the actual issue, it's only a case of "Conform to ShellCheck"
