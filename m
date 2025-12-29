From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Mon, 29 Dec 2025 04:15:11 +0000
Message-ID: <418368.rc2650151583@nixpkgs.nixlore.dev>
In-Reply-To: <418368.patch.69096c375232@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev> <418368.patch.69096c375232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#discussion_r2650151583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cp -r ${qjsExtLib} ../qjs-ext-lib
> +    cp -r ${justjs-scripts} ../justjs
> +
> +    cd src

Have you tried using sourceRoot attribute ? This would prevent cd'ing manually in the directory. 

The 2 previous copy steps might go in a pre configure step.
