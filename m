From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Sun, 27 Sep 2026 23:57:57 +0000
Message-ID: <413627.rc4117532426@nixpkgs.nixlore.dev>
In-Reply-To: <413627.rc4114945577@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev> <413627.rc4114945577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#discussion_r4117532426
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
> @@ -6,11 +6,42 @@
> [...]
>    cfg = config.nix.sshServe;
> -  command =
> -    if cfg.protocol == "ssh" then
> -      "nix-store --serve ${lib.optionalString cfg.write "--write"}"
> -    else
> -      "nix-daemon --stdio";
> +  template =
> +    input: command: "    ${lib.escapeShellArg input})\n      ${lib.escapeShellArgs command}\n      ;;";

Fair enough, changed in the latest version of the PR.
