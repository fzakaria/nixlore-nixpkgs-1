From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 13:10:16 +0000
Message-ID: <316934.rc1627744223@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627744223
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -334,7 +334,12 @@ in
>          '';
>        };
>  
> -
> +      enableMozillaRecommendations = mkEnableOption "" // {
> +        descrption = ''
> +          Whether to enable Mozilla's recommended cryptographic algorithms, per
> +          https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67.

Note that `enableMozillaRecommendations` uses the exact algorithms as listed on its page, which is slightly different to the set of algorithms that we previously had.

https://github.com/mozilla/infosec.mozilla.org/blob/master/docs/guidelines/openssh.md is the right place to engage/query with Mozilla's recommendations.
