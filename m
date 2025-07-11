From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 09:13:31 +0000
Message-ID: <424105.rc2200166569@nixpkgs.nixlore.dev>
In-Reply-To: <424105.rc2199932180@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.rc2199932180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200166569
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,444 @@
> [...]
> +      configurePhase = ''
> +        runHook preConfigure
> +
> +        if [ "${featureVersion}" = "21" ] || [ "${featureVersion}" = "23" ] || [ "${featureVersion}" = "24" ]; then
> +          export SOURCE_DATE_EPOCH=315532802
> +        fi
> +
> +        bash configure \

For this point, I've tested several approaches and I like to keep it simple.
The idea of ​​modifying the file and making it executable is to simply remove bash configure for ./configure.

Initially, I wanted to use: `configureFlags = [`

But I don't rule out the fact that there may be a better approach than mine.
