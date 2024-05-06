From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: Rename `system.forbiddenDependenciesRegex` to `system.forbiddenDependenciesRegexes`
Date: Mon, 06 May 2024 18:06:47 +0000
Message-ID: <301827.rc1591377626@nixpkgs.nixlore.dev>
In-Reply-To: <301827.patch.8814c364a386@nixpkgs.nixlore.dev>
References: <301827@nixpkgs.nixlore.dev> <301827.patch.8814c364a386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301827#discussion_r1591377626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -289,15 +290,14 @@ in
> [...]
>        optionalString
> -        (config.system.forbiddenDependenciesRegex != "")
> -        ''
> -          if [[ $forbiddenDependenciesRegex != "" && -n $closureInfo ]]; then
> -            if forbiddenPaths="$(grep -E -- "$forbiddenDependenciesRegex" $closureInfo/store-paths)"; then
> +        (config.system.forbiddenDependenciesRegexes != []) (lib.concatStringsSep "\n" (map (regex: ''
> +          if [[ ${regex} != "" && -n $closureInfo ]]; then
> +            if forbiddenPaths="$(grep -E -- "${regex}" $closureInfo/store-paths)"; then

Note this only reports one item in the  forbidden dependency list at a time so there's room for improvement
