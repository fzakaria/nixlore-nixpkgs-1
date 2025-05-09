From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Fri, 09 May 2025 15:44:42 +0000
Message-ID: <402539.rc2081962715@nixpkgs.nixlore.dev>
In-Reply-To: <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev> <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#discussion_r2081962715
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit (mcat-unwrapped) pname version meta;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    makeWrapper ${lib.getExe mcat-unwrapped} $out/bin/mcat --prefix PATH : ${
> +      lib.makeBinPath ((lib.optional useChromium chromium) ++ (lib.optional useFfmpeg ffmpeg))

```suggestion
      lib.makeBinPath ((lib.optional useChromium chromium) ++ (lib.optional useFfmpeg ffmpeg-headless))
```
