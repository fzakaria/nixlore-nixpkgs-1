From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-co-author: init at 0.2.0
Date: Wed, 21 May 2025 08:23:02 +0000
Message-ID: <304123.rc2099677083@nixpkgs.nixlore.dev>
In-Reply-To: <304123.patch.cbcc0bb228e5@nixpkgs.nixlore.dev>
References: <304123@nixpkgs.nixlore.dev> <304123.patch.cbcc0bb228e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304123#discussion_r2099677083
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-co-author/package.nix b/pkgs/by-name/gi/git-co-author/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp git-co-author $out/bin
> +    wrapProgram $out/bin/git-co-author \
> +      --prefix PATH : ${lib.makeBinPath [bash]}
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp git-co-author $out/bin
    wrapProgram $out/bin/git-co-author \
      --prefix PATH : ${lib.makeBinPath [bash]}

    runHook postInstall
  '';
```
