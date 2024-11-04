From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plandex-server: add git to path
Date: Mon, 04 Nov 2024 02:17:23 +0000
Message-ID: <353390.rc1827130270@nixpkgs.nixlore.dev>
In-Reply-To: <353390.patch.88e1c5d40464@nixpkgs.nixlore.dev>
References: <353390@nixpkgs.nixlore.dev> <353390.patch.88e1c5d40464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353390#discussion_r1827130270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
> @@ -22,8 +23,12 @@ buildGoModule rec {
>  
>    postInstall = ''
>      cp -r migrations $out/migrations
> +    wrapProgram $out/bin/plandex-server \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}

This should be in `postFixup` instead
