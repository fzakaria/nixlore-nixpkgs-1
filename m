From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kickoff: use `finalAttrs`
Date: Wed, 14 May 2025 00:04:31 +0000
Message-ID: <406511.rc2087789958@nixpkgs.nixlore.dev>
In-Reply-To: <406511.patch.cd7bb909278d@nixpkgs.nixlore.dev>
References: <406511@nixpkgs.nixlore.dev> <406511.patch.cd7bb909278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406511#discussion_r2087789958
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kickoff/package.nix b/pkgs/by-name/ki/kickoff/package.nix
> @@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    postInstall = ''
> -    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${libPath}"
> +    wrapProgram "$out/bin/kickoff" --prefix LD_LIBRARY_PATH : "${finalAttrs.libPath}"

I'd argue this is actually fine given it's used here and not just in `src.version`.

cc @superherointj, given your -1, what do you think?
