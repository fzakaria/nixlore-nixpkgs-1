From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblast: init at 0.7.0
Date: Sat, 07 Dec 2024 12:06:17 +0000
Message-ID: <343460.rc1874405989@nixpkgs.nixlore.dev>
In-Reply-To: <343460.patch.def6d0caf379@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev> <343460.patch.def6d0caf379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460#discussion_r1874405989
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sblast/package.nix b/pkgs/by-name/sb/sblast/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/sblast \
> +        --suffix PATH : ${lib.makeBinPath [ pulseaudio ]}

also ffmepg?

```
=> ./results/sblast-x86_64-linux/bin/sblast 
dependency: exec: "ffmpeg": executable file not found in $PATH
```
