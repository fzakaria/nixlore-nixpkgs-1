From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add nssTools as a runtime dependency
Date: Sun, 07 Jan 2024 14:02:10 +0000
Message-ID: <279252.rc1444011662@nixpkgs.nixlore.dev>
In-Reply-To: <279252.rc1444005356@nixpkgs.nixlore.dev>
References: <279252@nixpkgs.nixlore.dev> <279252.rc1444005356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279252#discussion_r1444011662
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -25,8 +27,12 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  buildInputs = [ makeBinaryWrapper ];
> +
>    postInstall = ''
>      mv $out/bin/symfony-cli $out/bin/symfony
> +
> +    wrapProgram $out/bin/symfony --prefix PATH : ${lib.makeBinPath [ nssTools ]}

It doesn’t work. What do you think about this ?

```
  postInstall = ''
    mkdir $out/libexec
    mv $out/bin/symfony-cli $out/libexec/symfony

    makeBinaryWrapper $out/libexec/symfony $out/bin/symfony \
      --prefix PATH : ${lib.makeBinPath [ nssTools ]}
  '';
```
