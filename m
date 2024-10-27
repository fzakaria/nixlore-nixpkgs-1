From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shdotenv: init at 0.14.0
Date: Sun, 27 Oct 2024 06:12:47 +0000
Message-ID: <348161.rc1817990206@nixpkgs.nixlore.dev>
In-Reply-To: <348161.patch.d2dedd3c316b@nixpkgs.nixlore.dev>
References: <348161@nixpkgs.nixlore.dev> <348161.patch.d2dedd3c316b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348161#discussion_r1817990206
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdotenv/package.nix b/pkgs/by-name/sh/shdotenv/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    gawk
> +  ];
> +
> +  preInstall = ''
> +    export PREFIX="$out"
> +    mkdir -p $out/bin
> +  '';

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];

  preInstall = ''
    mkdir -p $out/bin
  '';
  
  postFixup = ''
    wrapProgram $out/bin/shdotenv \
      --prefix PATH : ${lib.makeBinPath [ coreutils gawk ]}
  '';
```
