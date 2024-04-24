From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 24 Apr 2024 16:17:16 +0000
Message-ID: <306457.rc1578179219@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1578103576@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1578103576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1578179219
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -322,6 +322,12 @@ in
>                  description = "Disable external SSH feature.";
>                };
>  
> +              START_SSH_SERVER = mkOption {
> +                type = types.bool;
> +                default = false;
> +                description = "When enabled, use the built-in SSH server.";
> +              };

My rationale behind adding the option to the documentation is that it's utilized inside the module itself. Since it's part of that, I feel that it's a good idea to also have it in the documentation, in case someone doesn't look at the upstream's configuration documentation. While that's not something you should do, it's bound to happen, and so I feel that the module should have documentation for at least every option that it uses internally.
