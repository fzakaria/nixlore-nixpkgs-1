From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pencil2d: add ffmpeg dependency; fix build id
Date: Wed, 28 May 2025 00:53:15 +0000
Message-ID: <411080.rc2110624749@nixpkgs.nixlore.dev>
In-Reply-To: <411080.patch.78a0e4dfadce@nixpkgs.nixlore.dev>
References: <411080@nixpkgs.nixlore.dev> <411080.patch.78a0e4dfadce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411080#discussion_r2110624749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
> @@ -14,19 +16,27 @@ stdenv.mkDerivation (FinalAttrs: {
>      repo = "pencil";
>      tag = "v${FinalAttrs.version}";
>      hash = "sha256-OuZpKgX2BgfuQdnjk/RTBww/blO1CIrYWr7KytqcIbQ=";
> +    leaveDotGit = true;

this requires you to update the hash to have an effect. Also it is known to be unstable and cause hash mismatches. Please extract the info you need in `postFetch` and delete the `.git` folders. There are many examples in nixpkgs
