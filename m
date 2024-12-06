From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chsrc: init at 0.1.9
Date: Fri, 06 Dec 2024 17:17:36 +0000
Message-ID: <362373.rc1873729339@nixpkgs.nixlore.dev>
In-Reply-To: <362373.patch.ff1502b97d89@nixpkgs.nixlore.dev>
References: <362373@nixpkgs.nixlore.dev> <362373.patch.ff1502b97d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362373#discussion_r1873729339
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 chsrc $out/bin/chsrc
> +    install -Dm644 doc/chsrc.1 -t $out/share/man/man1/
> +    makeinfo doc/chsrc.texi --output=chsrc.info
> +    install -Dm 644 chsrc.info -t $out/share/info/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 chsrc $out/bin/chsrc
    install -Dm644 doc/chsrc.1 -t $out/share/man/man1/
    makeinfo doc/chsrc.texi --output=chsrc.info
    install -Dm 644 chsrc.info -t $out/share/info/
    runHook postInstall
  '';
```
