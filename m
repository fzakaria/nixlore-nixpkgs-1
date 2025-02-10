From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Mon, 10 Feb 2025 05:22:20 +0000
Message-ID: <379858.rc1948410278@nixpkgs.nixlore.dev>
In-Reply-To: <379858.rc1948275779@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.rc1948275779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948410278
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> +  dontBuild = true;
>  
>    installPhase = ''
> -    install -D './${version}/bin/mas' "$out/bin/mas"
> -    installShellCompletion --cmd mas --bash './${version}/etc/bash_completion.d/mas'
> +    mkdir -p $out/bin
> +    cp mas $out/bin
>    '';

Unfortunately, no. As I mention in the description, the pkg doesn’t contain any completion files. It looks like the project has never included the completions in the .pkg files, and the tarballs aren’t produced for newer versions. So it looks like we’d wait until this is built from source.
