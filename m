From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Thu, 16 Jan 2025 16:45:32 +0000
Message-ID: <372249.rc1918879826@nixpkgs.nixlore.dev>
In-Reply-To: <372249.rc1918454404@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.rc1918454404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1918879826
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  buildAndTestSubdir = cargoRoot;
> +
> +  postPatch = ''
> +    substituteInPlace $cargoRoot/Cargo.toml \
> +      --replace-fail '"devtools"' '"devtools", "rustls-tls"'
> +    substituteInPlace $cargoRoot/tauri.conf.json \
> +      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'

I prefer the previous solution as that looks much simpler and this could break after upstream updates. What are the benefits of patching the paths in over adding the required packages to PATH?
