From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 08:11:11 +0000
Message-ID: <309573.rc1598051995@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598051995
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    python312
> +    zstd
> +  ];
> +
> +  unpackPhase = with lib.strings; ''
> +    mkdir -p $out/src/src/external
> +    cp --no-preserve=all -rf $src/* $out/src
> +    ${(concatStringsSep "\n" (map(dep: "tar -xzf ${dep} -C $out/src/src/external") dependencies))}

```suggestion
    ${concatMapStringsSep "\n" (dep: "tar -xzf ${dep} -C $out/src/src/external") dependencies}
```
