From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nocodb: init
Date: Tue, 04 Feb 2025 12:35:40 +0000
Message-ID: <378544.rc1941085795@nixpkgs.nixlore.dev>
In-Reply-To: <378544.patch.a1703b181969@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev> <378544.patch.a1703b181969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544#discussion_r1941085795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocodb/package.nix b/pkgs/by-name/no/nocodb/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +        node-gyp rebuild
> +        cd -
> +    done
> +
> +    cp -r ./node_modules $out/share/nocodb/node_modules
> +    cp -r ./packages/nocodb/node_modules $out/share/nocodb/packages/nocodb/node_modules
> +
> +    makeWrapper "${lib.getExe nodePackages.nodejs}" "$out/bin/${finalAttrs.pname}" \

```suggestion
    makeWrapper "${lib.getExe nodejs}" "$out/bin/nocodb" \
```

nodePackages is kinda deprecated and pname is not the binary name
