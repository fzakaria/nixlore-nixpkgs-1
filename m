From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol.*: 1.4.0 -> 1.4.4
Date: Mon, 25 Nov 2024 16:51:26 +0000
Message-ID: <358289.rc1856949219@nixpkgs.nixlore.dev>
In-Reply-To: <358289.rc1856873127@nixpkgs.nixlore.dev>
References: <358289@nixpkgs.nixlore.dev> <358289.rc1856873127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358289#discussion_r1856949219
X-GitHub-Login: codifryed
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

Ok. This was changed to `sass-embedded` because of some npm warnings and this was the official recommended solution, in addition to some other config changes. I'll keep this is mind to see if we can get rid of it in the future though.
