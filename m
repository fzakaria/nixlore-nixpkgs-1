From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 16:20:53 +0000
Message-ID: <353950.rc1854215552@nixpkgs.nixlore.dev>
In-Reply-To: <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854215552
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -31,7 +31,11 @@ let
>  in
>  {
>    options.services.victoriametrics = {
> -    enable = mkEnableOption "VictoriaMetrics is a fast, cost-effective and scalable monitoring solution and time series database.";
> +    enable = mkEnableOption ''
> +      Whether to enable VictoriaMetrics in single-node mode.

`mkEnableOption` generates a description `Whether to enable <argument of mkEnableOption>.`, so this will look wrong in the manual.

I think at that point it's absolutely fine to use `mkOption`, whether or not two lines are saved is really not a big deal I'd argue.
