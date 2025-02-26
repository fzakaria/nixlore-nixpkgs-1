From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Wed, 26 Feb 2025 10:39:16 +0000
Message-ID: <381678.rc1971353666@nixpkgs.nixlore.dev>
In-Reply-To: <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev> <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#discussion_r1971353666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -220,7 +220,7 @@ let
>          gzip_types ${lib.concatStringsSep " " compressMimeTypes};
>        ''}
>  
> -      ${optionalString cfg.recommendedZstdSettings ''
> +      ${optionalString cfg.experimentalZstdSettings ''

What other issues does this module has beyond the ordering issue that is solved now (link to an issue)? We reviewed the code together and it looks pretty similar to other nginx compression modules. I don't think compression modules need a lot of maintenance anyway once they have been implemented correctly.
