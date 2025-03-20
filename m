From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ants: don't overwrite PATH in wrapper
Date: Thu, 20 Mar 2025 20:38:50 +0000
Message-ID: <391624.rc2006421522@nixpkgs.nixlore.dev>
In-Reply-To: <391624.patch.07a1d5542750@nixpkgs.nixlore.dev>
References: <391624@nixpkgs.nixlore.dev> <391624.patch.07a1d5542750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391624#discussion_r2006421522
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/ants/default.nix b/pkgs/applications/science/biology/ants/default.nix
> @@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      for file in $out/bin/*; do
> -      wrapProgram $file --set PATH "$out/bin"
> +      wrapProgram $file --prefix PATH : "$out/bin":${lib.makeBinPath [ coreutils ]}

I think its relatively safe to assume that coreutils are already in path, considering they are in stdenv. I think it was due to using `--set` that PATH was being disregarded before.
