From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Wed, 13 Nov 2024 17:15:19 +0000
Message-ID: <345941.rc1840860144@nixpkgs.nixlore.dev>
In-Reply-To: <345941.patch.da563aa66ffd@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.patch.da563aa66ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1840860144
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,28 +1,53 @@
> [...]
> -  configureFlags = [ "--enable-shared --disable-documentation" ];
> -  CXXFLAGS = [ "-std=c++17" ];
> +  configureFlags = [
> +    "--disable-documentation"
> +    "--enable-shared"
> +  ];
> +
> +  CXXFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [ "-std=c++17" ];

```suggestion
```

this is not needed. verified builds without it on with clang on aarch64 darwin
