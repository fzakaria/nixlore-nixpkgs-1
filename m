From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector: 1.10.1 -> 1.11.0
Date: Fri, 02 Feb 2024 19:41:53 +0000
Message-ID: <285882.rc1476608072@nixpkgs.nixlore.dev>
In-Reply-To: <285882.patch.9c23a78bd6d7@nixpkgs.nixlore.dev>
References: <285882@nixpkgs.nixlore.dev> <285882.patch.9c23a78bd6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285882#discussion_r1476608072
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-touch-detector/default.nix b/pkgs/tools/security/yubikey-touch-detector/default.nix
> @@ -33,9 +33,12 @@ buildGoModule rec {
> [...]
>    postInstall = ''
> -    install -Dm444 -t $out/share/doc/${pname} *.md
> +    install -Dm444 -t $out/share/doc/${pname} *.{md,example}
> +
> +    install -Dm444 -t $out/share/licenses/${pname} LICENSE
>  
>      install -Dm444 -t $out/share/icons yubikey-touch-detector.svg
> +    install -Dm444 -t $out/share/icons/hicolor/128x128/apps yubikey-touch-detector.png

should the package switch to using the newly added icon? i'm having my reservations on this project being able to redistribute the yubico logo as part of their own asset.
