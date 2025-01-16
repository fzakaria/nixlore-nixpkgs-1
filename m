From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Thu, 16 Jan 2025 02:13:27 +0000
Message-ID: <373494.rc1917567972@nixpkgs.nixlore.dev>
In-Reply-To: <373494.rc1917567001@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev> <373494.rc1917567001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#discussion_r1917567972
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -54,15 +66,32 @@ let
> [...]
>    '';
>  
> +  darwinInstallPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications/
> +

There needs to be a `bin/` directory containing `cursor` to execute from the command line. This addition should fix that.
