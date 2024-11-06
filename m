From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Wed, 06 Nov 2024 19:49:59 +0000
Message-ID: <344687.rc1831623894@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1831623894
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    makeWrapper ${lib.getExe jdk} $out/bin/lavalink \
> +      --add-flags "-jar $src"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    makeWrapper ${lib.getExe jdk} $out/bin/lavalink \
      --add-flags "-jar $src"
    runHook postInstall
  '';
```
