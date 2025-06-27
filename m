From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:25:54 +0000
Message-ID: <416148.rc2172165673@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172165673
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        };
> +        log = {
> +          level = "INFO";
> +          format = "common";
> +        };
> +        certificatesResolvers = {
> +          letsencrypt = {
> +            acme =

I'd recommend using `mkMerge` and `mkIf` here, if possible. (as well as everywhere else you have a conditional config snippet) Having lazy conditionals like `if` would increase the chance that undefined behaviour occurs in the unchecked part of the module.
