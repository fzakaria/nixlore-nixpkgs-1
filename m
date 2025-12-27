From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sat, 27 Dec 2025 22:53:26 +0000
Message-ID: <288926.rc2649366351@nixpkgs.nixlore.dev>
In-Reply-To: <288926.patch.cd179a77682b@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.patch.cd179a77682b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649366351
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
>          '';
>        };
>  
> +      defaultInterfaces = lib.mkOption {

I don't like using an empty list to mean something other than an empty list; `defaultInterfaces = "all"` would be the ideal UX, (I think you have to write the type as `either (enum [ "all" ]) (listOf str)`). Using `null` would be good too.
