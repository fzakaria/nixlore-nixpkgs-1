From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix-direnv`: 3.0.5 -> 3.0.6
Date: Tue, 03 Sep 2024 22:48:09 +0000
Message-ID: <339358.rc1742786118@nixpkgs.nixlore.dev>
In-Reply-To: <339358.patch.ea8ab50f9e8c@nixpkgs.nixlore.dev>
References: <339358@nixpkgs.nixlore.dev> <339358.patch.ea8ab50f9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339358#discussion_r1742786118
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix
> @@ -1,34 +1,36 @@
> [...]
> -  postPatch = ''
> -    sed -i 1iNIX_DIRENV_SKIP_VERSION_CHECK=1 direnvrc
> -  '';
> -
>    installPhase = ''
>      runHook preInstall
> -    install -m400 -D direnvrc $out/share/nix-direnv/direnvrc
> +    install -m400 -D direnvrc $out/share/${pname}/direnvrc

Any reason to not use `nix-direnv` here?
