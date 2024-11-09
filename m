From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-warp-time: init at 0.8.4
Date: Sat, 09 Nov 2024 18:15:52 +0000
Message-ID: <354046.rc1835482477@nixpkgs.nixlore.dev>
In-Reply-To: <354046.rc1835479968@nixpkgs.nixlore.dev>
References: <354046@nixpkgs.nixlore.dev> <354046.rc1835479968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354046#discussion_r1835482477
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-warp-time/package.nix b/pkgs/by-name/gi/git-warp-time/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/alerque/git-warp-time/releases/download/v${finalAttrs.version}/git-warp-time-${finalAttrs.version}.tar.zst";
> +    sha256 = "sha256-Xh30nA77cJ7+UfKlIslnyD+93AtnQ+8P3sCFsG0DAUk=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    nativeBuildInputs = [ zstd ];

> Ah ha! This is the missing bit of incantation I couldn't sus out. I do still wonder why it works locally for me but not in CI though. Is that because my local cache had the successful extract from the ZIP already so it skip the extraction phase?

Oh I get it now.. Yea let's see the error it will give and report an issue at https://github.com/NixOS/ofborg/issues/ . I'm pretty sure that Hydra won't fail either way.
