From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sun, 03 Dec 2023 20:10:26 +0000
Message-ID: <270950.rc1413198520@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839479@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1413198520
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    substituteInPlace Makefile --replace "git rev-parse --short HEAD" "echo nix"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mkbootimage -t $out/bin
> +    runHook postInstall
> +  '';

I've heard of this convention, but is it written down somewhere? If not, I'd say nitpick.
I can't find it in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) or the Nixpkgs Manual.
Furthermore, I have found example code in the Nixpkgs Manual that does not follow this convention: https://github.com/NixOS/nixpkgs/blob/631eca2e965325b4f006ae871421baa0b0074c79/doc/languages-frameworks/texlive.section.md?plain=1#L84-L94
