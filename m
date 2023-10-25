From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 25 Oct 2023 21:00:33 +0000
Message-ID: <262790.rc1372321776@nixpkgs.nixlore.dev>
In-Reply-To: <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1372321776
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -30,61 +32,67 @@ in
> [...]
> +        `wheel` group permission to run any command as any user.
> +      '';
> +    };
>  
> -    security.sudo.enable = mkOption {
> +    enable = mkOption {
>        type = types.bool;
>        default = true;

GitHub doesn't let me suggest accross this diff, but this goes for the whole option

```suggestion
    enable = lib.mkEnableOption (mdDoc
      "the {command}`sudo` command, which allows non-root users to execute commands as root"
    );
```
