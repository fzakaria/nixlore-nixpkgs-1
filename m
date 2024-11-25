From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol.*: 1.4.0 -> 1.4.4
Date: Mon, 25 Nov 2024 16:17:29 +0000
Message-ID: <358289.rc1856898340@nixpkgs.nixlore.dev>
In-Reply-To: <358289.rc1856873127@nixpkgs.nixlore.dev>
References: <358289@nixpkgs.nixlore.dev> <358289.rc1856873127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358289#discussion_r1856898340
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
> @@ -1,17 +1,25 @@
> [...]
>    inherit version src;
>    sourceRoot = "${src.name}/coolercontrol-ui";
>  
> -  npmDepsHash = "sha256-PpX9lk+yEG1auvBv5JBdMh7rjWoM0oTYJx6Nme5ij8s=";
> +  npmDepsHash = "sha256-j+bGOGIG9H/1z0dN8BfvWSi6gPvYmCV7l0ZNH8h3yeU=";
> +
> +  preBuild = ''
> +    autoPatchelf node_modules/sass-embedded-linux-x64/dart-sass/src/dart

Permanently needed, as `sass-embedded` includes a pre-compiled binary that requires patching to run.

> This package is an alternative to the [`sass`](https://www.npmjs.com/package/sass) package. It supports the same JS API as `sass` and is maintained by the same team, but where the `sass` package is pure JavaScript, `sass-embedded` is instead a JavaScript **wrapper around a native Dart executable**.

(Emphasis mine)
