From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sun, 14 Jul 2024 13:59:37 +0000
Message-ID: <327114.rc1677141138@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1677141138
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1887,6 +1924,35 @@ rec {
> [...]
> +    ```nix
> +    getInclude pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getInclude = getOutput' [ "include" "dev" ];

The "include" name is motivated by the name of the respective `outputX` bash variable: https://github.com/NixOS/nixpkgs/blob/e77f5a04778586b5b0a9ff4fc8507de0ca07cc10/pkgs/build-support/setup-hooks/multiple-outputs.sh#L52. Could have been "headers" or whatever

The bash variable defaults to `dev` and I'm not changing that because it'd trigger a mass rebuild and then maybe still break some (EDIT: handled in https://github.com/NixOS/nixpkgs/pull/328888/)
