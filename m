From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Wed, 02 Jul 2025 11:45:54 +0000
Message-ID: <421759.rc2179846297@nixpkgs.nixlore.dev>
In-Reply-To: <421759.patch.1fb02bc8f993@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev> <421759.patch.1fb02bc8f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#discussion_r2179846297
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -12,6 +12,15 @@ let
>  
>    login = (cfg.rpc.user != null && cfg.rpc.password != null);
>  
> +  startScriptContents = with cfg; ''
> +    #!/bin/sh
> +    cat ${configFile} > ${dataDir}/monerod.conf
> +    ${lib.optionalString (extraConfigFile != "") "cat ${extraConfigFile} >> ${dataDir}/monerod.conf"}
> +    ${lib.getExe' pkgs.monero-cli "monerod"} --config-file=${configFile} --non-interactive

I think configFile should be replaced by ${dataDir}/monerod.conf"
