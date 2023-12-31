From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 03:04:00 +0000
Message-ID: <261139.rc1438791739@nixpkgs.nixlore.dev>
In-Reply-To: <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438791739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -1,61 +1,127 @@
> [...]
> -      --replace "/opt/Bruno/bruno" "$out/bin/bruno"
> +    mkdir -p $out/opt/bruno $out/bin
> +
> +    pushd packages/bruno-electron/dist/linux-unpacked
> +
> +      cp -r locales resources{,.pak} $out/opt/bruno
> +
> +    popd

```suggestion
    cp -r packages/bruno-electron/dist/linux-unpacked/{locales,resources{,.pak}} $out/opt/bruno
```
Does this work? I am not sure
