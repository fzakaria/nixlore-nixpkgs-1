From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocraft: 2.4 -> 3.0
Date: Tue, 21 May 2024 11:21:21 +0000
Message-ID: <312267.rc1608151464@nixpkgs.nixlore.dev>
In-Reply-To: <312267.rc1607919766@nixpkgs.nixlore.dev>
References: <312267@nixpkgs.nixlore.dev> <312267.rc1607919766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312267#discussion_r1608151464
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monocraft/default.nix b/pkgs/data/fonts/monocraft/default.nix
> @@ -18,16 +18,14 @@ stdenv.mkDerivation {
> [...]
>    dontConfigure = true;
>    dontBuild = true;
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm644 -t $out/share/fonts/opentype *.otf
> -    install -Dm644 -t $out/share/fonts/truetype *.ttf
> +    find $srcs -name '*.otf' | xargs install -Dm644 --target $out/share/fonts/opentype

Yeah nice suggestion! I think `find` is necessary if we want to keep the same behavior as before of having a folder for the opentype and for the truetype varieties
