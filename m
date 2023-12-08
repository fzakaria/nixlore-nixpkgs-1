From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add writable option to services.ttyd
Date: Fri, 08 Dec 2023 09:07:08 +0000
Message-ID: <268504.rc1420140918@nixpkgs.nixlore.dev>
In-Reply-To: <268504.patch.192b2c317326@nixpkgs.nixlore.dev>
References: <268504@nixpkgs.nixlore.dev> <268504.patch.192b2c317326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504#discussion_r1420140918
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -75,6 +76,12 @@ in
>          description = lib.mdDoc "Signal to send to the command on session close.";
>        };
>  
> +      writable = mkOption {
> +        type = types.bool;
> +        default = false;

```suggestion
        type = types.nullOr types.bool;
        default = null;
```
