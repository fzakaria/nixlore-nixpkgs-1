From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] innoextract: modernize, change source, adopt
Date: Fri, 11 Dec 2026 21:46:18 +0000
Message-ID: <600909.rc4894342232@nixpkgs.nixlore.dev>
In-Reply-To: <600909.rc4894094125@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev> <600909.rc4894094125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909#discussion_r4894342232
X-GitHub-Login: NickCao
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

Nah I meant we could use the shell based `makeWrapper`?
