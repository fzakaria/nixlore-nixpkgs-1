From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sun, 28 Dec 2025 19:31:12 +0000
Message-ID: <288926.rc2649885775@nixpkgs.nixlore.dev>
In-Reply-To: <288926.rc2649366351@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.rc2649366351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649885775
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
>          '';
>        };
>  
> +      defaultInterfaces = lib.mkOption {

Good idea. I've included an apply rule to transform "all" values to an empty list as, internally, it makes checking if `defaultInterfaces` are all/non-empty a bit more elegant.
