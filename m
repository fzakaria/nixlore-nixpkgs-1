From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 11:20:00 +0000
Message-ID: <340125.rc1748052976@nixpkgs.nixlore.dev>
In-Reply-To: <340125.rc1748051663@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev> <340125.rc1748051663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#discussion_r1748052976
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -63,8 +64,11 @@ else appimageTools.wrapType2 {
>      let
>        contents = appimageTools.extract { inherit pname version src; };
>      in
> +    builtins.readFile "${makeWrapper}/nix-support/setup-hook" +

If `nativeBuildInputs` is not working, I think it would be better to source (e.g.: `. ${makeWrapper}/nix-support/setup-hook`) instead of using `builtins.readFile`.
