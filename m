From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Sun, 27 Sep 2026 10:11:31 +0000
Message-ID: <413627.rc4114945577@nixpkgs.nixlore.dev>
In-Reply-To: <413627.patch.23e34a0cf976@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev> <413627.patch.23e34a0cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627#discussion_r4114945577
X-GitHub-Login: me-and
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

```suggestion
    input: command: ''
      ${lib.escapeShellArg input})
      ${lib.escapeShellArgs command}
      ;;
    '';
```

This makes the resulting shell script slightly less readable, because Nix will strip the leading whitespace, but I think it makes the Nix code significantly more readable, and therefore on balance is an improvement.
