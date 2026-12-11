From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] innoextract: modernize, change source, adopt
Date: Fri, 11 Dec 2026 21:50:14 +0000
Message-ID: <600909.rc4894380171@nixpkgs.nixlore.dev>
In-Reply-To: <600909.rc4894094125@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev> <600909.rc4894094125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909#discussion_r4894380171
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
> @@ -2,64 +2,73 @@
> [...]
> +  '';
>  
>    nativeBuildInputs = [
>      cmake
> -    makeWrapper
>      mold
> +  ]
> +  ++ lib.optionals withGog [ makeBinaryWrapper ];

Which do you think is better to do? `makeWrapper` or patch it? Normally I'd say `makeWrapper` but since it's a two line substitute, I don't think it really matters which. I'll do whatever you think is best.
