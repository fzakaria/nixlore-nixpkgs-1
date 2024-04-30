From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scenefx: init at 0.1; swayfx-unwrapped: 0.3.2 -> 0.4, decouple from sway-unwrapped and other cleanup
Date: Tue, 30 Apr 2024 07:31:45 +0000
Message-ID: <307813.rc1584273858@nixpkgs.nixlore.dev>
In-Reply-To: <307813.patch.3513704e137d@nixpkgs.nixlore.dev>
References: <307813@nixpkgs.nixlore.dev> <307813.patch.3513704e137d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307813#discussion_r1584273858
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway/package.nix b/pkgs/by-name/sw/sway/package.nix
> @@ -13,9 +13,12 @@
>  
>  assert extraSessionCommands != "" -> withBaseWrapper;
>  
> -with lib;
> -
>  let
> +  inherit (builtins) replaceStrings;

Why not from lib?
