From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: init at 1.5.0
Date: Tue, 05 Dec 2023 20:46:32 +0000
Message-ID: <272320.rc1416258888@nixpkgs.nixlore.dev>
In-Reply-To: <272320@nixpkgs.nixlore.dev>
References: <272320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272320#discussion_r1416258888
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -787,6 +787,7 @@ mapAliases ({
>    rarian = throw "rarian has been removed as unused"; # Added 2023-07-05
>    rccl = throw "'rccl' has been replaced with 'rocmPackages.rccl'"; # Added 2023-10-08
>    rdc = throw "'rdc' has been replaced with 'rocmPackages.rdc'"; # Added 2023-10-08
> +  redoc-cli = redocly-cli; # Added 2023-12-05

Thinking about this some more, maybe the alias doesn't really make sense. The binary name is different, so this will still break when upgrading from `nixos-23.05`->`nixos-23.11`. Should I just remove this (broken) package?
