From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 2.1.2 -> 2.2.0
Date: Fri, 12 Jan 2024 15:48:48 +0000
Message-ID: <280499.rc1450628317@nixpkgs.nixlore.dev>
In-Reply-To: <280499.patch.e5472720170f@nixpkgs.nixlore.dev>
References: <280499@nixpkgs.nixlore.dev> <280499.patch.e5472720170f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280499#discussion_r1450628317
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -28,8 +28,8 @@ buildGoModule rec {
>    '';
>  
>    postInstall = ''
> -    install -D config/apx.json -t $out/share/apx/
> -    install -D man/man1/apx.1 -t $out/man/man1/
> +    install -m 444 -D config/apx.json -t $out/share/apx/
> +    install -m 444 -D man/man1/* -t $out/share/man/man1/

Let's make use of `installManPage`
