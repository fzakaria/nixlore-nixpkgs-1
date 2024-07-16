From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyssa: init at 0-unstable-2024-06-01
Date: Tue, 16 Jul 2024 00:29:01 +0000
Message-ID: <317793.rc1678578667@nixpkgs.nixlore.dev>
In-Reply-To: <317793.patch.55a075d9a613@nixpkgs.nixlore.dev>
References: <317793@nixpkgs.nixlore.dev> <317793.patch.55a075d9a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317793#discussion_r1678578667
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyssa/package.nix b/pkgs/by-name/ly/lyssa/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [ pkg-config taglib makeWrapper ];
> +
> +  postFixup = ''
> +      wrapProgram $out/bin/lyssa \
> +      --prefix PATH : ${
> +      lib.makeBinPath [ jq exiftool stb miniaudio yt-dlp ffmpeg python3Packages.glad ]
> +    }
> +'';

maybe use a `let` block to avoid long `${...}` expression
```suggestion
  postFixup = let
    runtime-deps = lib.makeBinPath [
      jq
      exiftool
      stb
      miniaudio
      yt-dlp
      ffmpeg
      python3Packages.glad
    ];
  in ''
    wrapProgram $out/bin/lyssa \
      --prefix PATH : ${runtime-deps}
  '';
```
