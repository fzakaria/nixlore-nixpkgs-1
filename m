From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:02:47 +0000
Message-ID: <416148.rc2172116842@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172116842
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        description = ''
> +          Whether to open ports 80, 443, and 51820 in the firewall for the Pangolin service(s).
> +        '';
> +      };
> +
> +      baseDomain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "example.com";

I'd set this to `null`, forcing users to select a subdomain instead of accidentally trying to deploy to `example.com`.

```suggestion
        type = with lib.types; nullOr str;
        default = null;
```
You know the drill w.r.t assertions.
