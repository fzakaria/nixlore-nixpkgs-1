From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Fri, 04 Oct 2024 12:54:49 +0000
Message-ID: <337736.rc1787674862@nixpkgs.nixlore.dev>
In-Reply-To: <337736.patch.f7d992d6dde3@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.patch.f7d992d6dde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1787674862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -2,29 +2,42 @@
> [...]
>      runHook preInstall
>  
> -    install -Dm755 -T $src $out/bin/sysdig-cli-scanner
> -
> -    wrapProgram $out/bin/sysdig-cli-scanner \
> -      --add-flags --dbpath="\$HOME/.cache/sysdig-cli-scanner/"
> +    install -Dm755 -T $src $out/libexec/${pname}
> +    install -Dm755 -T ${wrapper} $out/bin/${pname}

pname should not be substituted wherever possible. Please write he package name out.
