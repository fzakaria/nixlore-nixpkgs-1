From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyan: ensure reproducible builds by disabling ad-hoc codesigning
Date: Sat, 05 Apr 2025 16:25:57 +0000
Message-ID: <395875.rc2029911494@nixpkgs.nixlore.dev>
In-Reply-To: <395875.patch.2267acba7097@nixpkgs.nixlore.dev>
References: <395875@nixpkgs.nixlore.dev> <395875.patch.2267acba7097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395875#discussion_r2029911494
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyan/package.nix b/pkgs/by-name/ny/nyan/package.nix
> @@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
>      flex
>    ];
>  
> +  preConfigure = lib.optional stdenv.hostPlatform.isDarwin ''

Nit:

```suggestion
  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
```

This is optional, not blocking at all the PR.
