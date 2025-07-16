From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Wed, 16 Jul 2025 11:19:27 +0000
Message-ID: <381678.rc2210058639@nixpkgs.nixlore.dev>
In-Reply-To: <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev> <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#discussion_r2210058639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -171,6 +171,14 @@ let
>            quic_bpf on;
>          ''}
>  
> +        ${optionalString cfg.experimentalZstdSettings ''

In line 253 we still have recommendedZstdSettings which will probably break eval and I don't think that the move of the setting was intentional.
