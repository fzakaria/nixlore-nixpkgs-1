From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Tue, 11 Feb 2025 17:46:07 +0000
Message-ID: <376490.rc1951312387@nixpkgs.nixlore.dev>
In-Reply-To: <376490.rc1941747580@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.rc1941747580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1951312387
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -182,6 +182,12 @@ let
>          fi
>        '';
> 
> +  finalJson =
> +    if cfg.provision.extraJsonFile != null then
> +      "<(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${provisionStateJson} ${cfg.provision.extraJsonFile})"

I tried a few things with python but couldn't merge nested types either... Since the accepted JSON scheme doesn't take any nested types (going by https://github.com/oddlama/kanidm-provision#json-schema, @oddlama could you please confirm?), would mentioning this in the option description be an acceptable 'solution'/compromise? @SuperSandro2000
