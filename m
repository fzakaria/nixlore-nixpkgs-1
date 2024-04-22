From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Mon, 22 Apr 2024 11:36:49 +0000
Message-ID: <305019.rc1574608069@nixpkgs.nixlore.dev>
In-Reply-To: <305019.patch.84903ddd2de8@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.patch.84903ddd2de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1574608069
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -r . $out

I don't think that copying everything is necessary, certainly not node_modules as the js is only for running the client in the web browser, https://github.com/search?q=repo%3Agristlabs%2Fgrist-core+bundle.js&type=code and https://github.com/gristlabs/grist-core/blob/main/buildtools/webpack.config.js semm to indicate that all the js outputs will be put in the `static` folder and are self-contained
