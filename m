From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcgroup: fix static build
Date: Sat, 24 May 2025 02:36:38 +0000
Message-ID: <404243.rc2105676046@nixpkgs.nixlore.dev>
In-Reply-To: <404243.patch.deb0b2908f17@nixpkgs.nixlore.dev>
References: <404243@nixpkgs.nixlore.dev> <404243.patch.deb0b2908f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404243#discussion_r2105676046
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
> @@ -21,15 +23,30 @@ stdenv.mkDerivation rec {
> [...]
> -    systemdLibs
> -  ];
> +  buildInputs =
> +    [
> +      pam
> +    ]
> +    ++ lib.optional enableSystemd systemdLibs
> +    ++ lib.optional stdenv.targetPlatform.isMusl musl-fts;

```suggestion
    ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
```

Not sure why it has `targetPlatform`. Maybe I'm wrong.
