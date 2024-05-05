From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/by-name: Fix some unstableGitUpdater users
Date: Sun, 05 May 2024 00:20:13 +0000
Message-ID: <309129.rc1590184127@nixpkgs.nixlore.dev>
In-Reply-To: <309129.patch.cbc714a4d5b7@nixpkgs.nixlore.dev>
References: <309129@nixpkgs.nixlore.dev> <309129.patch.cbc714a4d5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309129#discussion_r1590184127
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
> @@ -47,7 +47,9 @@ stdenv.mkDerivation rec {
>      (lib.mesonBool "examples" (!stdenv.isDarwin))
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    tagPrefix = "alpha";

```suggestion
    # soversion is set to 0, and only alpha versions are available
    hardcodeZeroVersion = true;
```

Maybe I'm wrong but I don't think they mean to increment major versions on each alpha, I'd take it to mean they're still pre-1.0. If they are planning on releasing 1.0 in the future then their versioning would also be incompatible, reinforcing that 0 probably fits better IMO
