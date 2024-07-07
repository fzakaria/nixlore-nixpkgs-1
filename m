From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 11:59:04 +0000
Message-ID: <272380.rc1667678406@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.62d13413f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667678406
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mitm-cache/default.nix b/pkgs/build-support/mitm-cache/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit openssl;
> +    ephemeral_port_reserve = python3Packages.ephemeral-port-reserve;
> +  };
> +
> +  passthru.fetch = callPackage ./fetch.nix { };
> +
> +  meta = with lib; {
> +    description = "A MITM caching proxy for use in nixpkgs";

I'm curious how it operates.
It's not immediately obvious, also after reading

```suggestion
    description = "A MITM caching proxy for use in nixpkgs";
    homepage = "https://github.com/chayleaf/mitm-cache#readme";
```

It seems that the solution is very general. I suppose it could work for other JVM ecosystems too, or even outside of that world?
