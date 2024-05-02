From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added aarch64-darwin version of lmstudio + updated lmstudio to 0.2.22
Date: Thu, 02 May 2024 21:21:29 +0000
Message-ID: <308621.rc1588414817@nixpkgs.nixlore.dev>
In-Reply-To: <308621.patch.90ee270cf5b4@nixpkgs.nixlore.dev>
References: <308621@nixpkgs.nixlore.dev> <308621.patch.90ee270cf5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308621#discussion_r1588414817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications

Remove `mkdir`, use `install`.
