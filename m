From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Mon, 23 Dec 2024 02:01:24 +0000
Message-ID: <350645.rc1895155286@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1895155286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +        ${lib.getExe removeReferencesTo} \
> +        -t "${nodeSources}" {}           \;
> +      ))
> +    done
> +
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/pds" \
> +      --add-flags --enable-source-maps                \
> +      --add-flags "$out/lib/pds/index.js"             \

```suggestion
    makeWrapper "${lib.getExe nodejs}" "$out/bin/pds" \
      --add-flags --enable-source-maps \
      --add-flags "$out/lib/pds/index.js" \
```
