From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosh: add `programs.mosh.openFirewall`
Date: Wed, 13 Dec 2023 06:21:31 +0000
Message-ID: <273313.rc1424897142@nixpkgs.nixlore.dev>
In-Reply-To: <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
References: <273313@nixpkgs.nixlore.dev> <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273313#discussion_r1424897142
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -1,36 +1,29 @@
> [...]
>    options.programs.mosh = {
> -    enable = mkOption {
> -      description = lib.mdDoc ''
> -        Whether to enable mosh. Note, this will open ports in your firewall!
> -      '';
> -      default = false;
> -      type = lib.types.bool;
> +    enable = lib.mkEnableOption "Whether to enable mosh.";

```suggestion
    enable = lib.mkEnableOption "mosh";
```
