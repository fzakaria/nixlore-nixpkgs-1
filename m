From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Thu, 09 Oct 2025 07:54:01 +0000
Message-ID: <384207.rc2415888584@nixpkgs.nixlore.dev>
In-Reply-To: <384207.patch.e9d4990ab119@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.patch.e9d4990ab119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2415888584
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

doing the substitution for this line in the expression
`ipcall cfg "ip addr" "$HOST_ADDRESS" "hostAddress"` (as we see below)
would result in
```sh
  if [[ -n "''${$HOST_ADDRESS-}" ]]; then
```
but that is not what we want, right?
For this fix to work I think we also need to remove the `$` from the values of the `variable` parameter in the `ipcall` expressions bellow.
