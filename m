From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: build from source instead of binary
Date: Fri, 12 Apr 2024 06:59:14 +0000
Message-ID: <301739.rc1562103751@nixpkgs.nixlore.dev>
In-Reply-To: <301739.patch.7002413a6b41@nixpkgs.nixlore.dev>
References: <301739@nixpkgs.nixlore.dev> <301739.patch.7002413a6b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301739#discussion_r1562103751
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -1,39 +1,60 @@
> [...]
> +      rev = version;
> +      hash = "sha256-FNCZH8LZXYyrz5SRIV8P7MruN+t6Qvl96Aa73q3InMI=";
> +      name = "${pname}-${version}";
> +    };
> +
> +    dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +
> +    nugetDeps = ./library-nuget-deps.nix;

How about just removing `library-nuget-deps.nix` and use an empty list? Or if possible, removing the attribute `nugetDeps` completely ?
