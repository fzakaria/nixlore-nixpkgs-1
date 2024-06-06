From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkman: 1.5.4 -> 2.0.1
Date: Thu, 06 Jun 2024 20:43:10 +0000
Message-ID: <317486.rc1630213498@nixpkgs.nixlore.dev>
In-Reply-To: <317486.patch.cb9a16d3b04e@nixpkgs.nixlore.dev>
References: <317486@nixpkgs.nixlore.dev> <317486.patch.cb9a16d3b04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317486#discussion_r1630213498
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -32,7 +41,8 @@ buildGoModule rec {
>  
>    installPhase = ''
>      runHook preInstall
> -    make PREFIX=$out install
> +    install -Dm755 darkman -t "$out/bin"
> +    make PREFIX="$out" install

Same here
```suggestion
    install -Dm755 darkman -t $out/bin
    make PREFIX=$out install
```
