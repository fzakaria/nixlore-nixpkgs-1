From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.3.10 -> 1.4.1
Date: Sun, 02 Jun 2024 22:21:39 +0000
Message-ID: <309053.rc1623662337@nixpkgs.nixlore.dev>
In-Reply-To: <309053.patch.b2f458b65901@nixpkgs.nixlore.dev>
References: <309053@nixpkgs.nixlore.dev> <309053.patch.b2f458b65901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309053#discussion_r1623662337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
> @@ -33,44 +30,35 @@ in
> [...]
> -      url = "https://github.com/open62541/open62541/commit/023d4b6b8bdec987f8f3ffee6c09801bbee4fa2d.patch";
> -      sha256 = "sha256-mq4h32js2RjI0Ljown/01SXA3gc+7+zX8meIcvDPvoA=";
> -    })
> -  ];
> -
>    cmakeFlags = [
> -    "-DOPEN62541_VERSION=v${finalAttrs.version}"
> +    (lib.cmakeFeature "OPEN62541_VERSION" "v${finalAttrs.version}")

```suggestion
    (lib.cmakeFeature "OPEN62541_VERSION" finalAttrs.src.rev)
```
