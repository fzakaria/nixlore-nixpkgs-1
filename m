From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nncp: refactor configuration merging
Date: Tue, 08 Oct 2024 17:50:47 +0000
Message-ID: <347262.rc1792282344@nixpkgs.nixlore.dev>
In-Reply-To: <347262.patch.82300d0ffef2@nixpkgs.nixlore.dev>
References: <347262@nixpkgs.nixlore.dev> <347262.patch.82300d0ffef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347262#discussion_r1792282344
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nncp.nix b/nixos/modules/programs/nncp.nix
> @@ -74,19 +74,13 @@ in {
> [...]
> -        done
> -        nncp-cfgdir -load $nncpCfgDir > ${nncpCfgFile}
> -        rm -rf $nncpCfgDir
> +        umask 127
> +        rm -f ${nncpCfgFile}
> +        for f in ${jsonCfgFile} ${builtins.toString config.programs.nncp.secrets}
> +        do
> +          ${lib.getExe pkgs.hjson-go} -c <$f

I would put quotes around `$f` to prevent some shell surprises, but other than that it's good.
