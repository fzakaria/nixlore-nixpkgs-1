From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 18:43:42 +0000
Message-ID: <294409.rc1532619094@nixpkgs.nixlore.dev>
In-Reply-To: <294409.patch.e91b378f173c@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev> <294409.patch.e91b378f173c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1532619094
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix
> @@ -6,34 +6,39 @@
> [...]
>    buildInputs = [
>      zstd
> +    libsoup_3
>    ] ++ lib.optionals stdenv.isLinux [
>      openssl
>    ] ++ lib.optionals stdenv.isDarwin [
> -    Security
> +    darwin.Security

```suggestion
    darwin.apple_sdk.frameworks.Security
```

`darwin.Security` looks like a questionable alias, I'm not sure if it would last long in Nixpkgs.
