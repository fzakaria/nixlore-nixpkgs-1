From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Tue, 26 Dec 2023 18:10:57 +0000
Message-ID: <274804.rc1436562905@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1436414936@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1436414936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1436562905
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -45,6 +60,10 @@ stdenv.mkDerivation  rec {
>    '';
>  
>    meta = with lib; {
> +    # --with-pmix silently disables gforker,
> +    # cf. the comment about pmixSupport above
> +    broken = pmixSupport && processManagers != ["slurm"];

Oh wow, I thought pmix is the principal thing to support slurm 😅 What's there not to love about autotools
