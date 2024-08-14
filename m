From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Wed, 14 Aug 2024 16:58:04 +0000
Message-ID: <332733.rc1717271713@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1717271713
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,26 +1,33 @@
> [...]
>    unpackPhase = ''
> -    runHook preUnpack
> -
> -    ar x $src
> -    tar -I ${zstd}/bin/zstd -xvf data.tar.zst
> -
> -    runHook postUnpack
> +    ${dpkg}/bin/dpkg -x $src ./

```suggestion
    runHook preUnpack
    
    ${dpkg}/bin/dpkg -x $src ./
    
    runHook postUnpack
```

Minor thing, but it's a good idea to add the `pre`/`post` hooks when overriding phases.
