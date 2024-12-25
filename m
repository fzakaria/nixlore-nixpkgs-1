From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libesmtp: fix gcc14 build
Date: Wed, 25 Dec 2024 00:33:19 +0000
Message-ID: <368001.rc1897013295@nixpkgs.nixlore.dev>
In-Reply-To: <368001.patch.e92dd77c4874@nixpkgs.nixlore.dev>
References: <368001@nixpkgs.nixlore.dev> <368001.patch.e92dd77c4874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368001#discussion_r1897013295
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libesmtp/package.nix b/pkgs/by-name/li/libesmtp/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [ openssl ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";

```suggestion
  mesonFlags = [ "-Dc_args=-D_DEFAULT_SOURCE" ];
```

or `mesonFlags = lib.optional (stdenv.hostPlatform.libc == "glibc") "-Dc_args=-D_DEFAULT_SOURCE";`
