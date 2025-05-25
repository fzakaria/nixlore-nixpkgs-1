From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Sun, 25 May 2025 12:51:55 +0000
Message-ID: <410377.rc2106192650@nixpkgs.nixlore.dev>
In-Reply-To: <410377.patch.ed6e2483d830@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.patch.ed6e2483d830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106192650
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-hxrhU5eUnz5xh6UL0D9R1YlPJFf/buoIBkIzBiqCC2Y=";
> +  };
> +
> +  build-system = with python3Packages; [ flit ];
> +
> +  buildInputs = [ ffmpeg ];

looks like this needs to be patched into the source in a `fixupPhase` somewhere; when building and running, I get:

```
$ ./result/bin/gamdl https://music.apple.com/us/song/toro/1736025976
[INFO     08:49:54] Starting Gamdl
[CRITICAL 08:49:54] ffmpeg not found at "ffmpeg"
```
