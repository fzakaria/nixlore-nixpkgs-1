From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Sat, 21 Jun 2025 16:12:02 +0000
Message-ID: <418219.rc2160074583@nixpkgs.nixlore.dev>
In-Reply-To: <418219.rc2159996245@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev> <418219.rc2159996245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#discussion_r2160074583
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podget/package.nix b/pkgs/by-name/po/podget/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    installShellFiles
> +  ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    installManPage DOC/podget.7
> +    install -m755 -D podget $out/bin/podget

The suggested change breaks the installPhase. Please elaborate.

``` bash
       > Running phase: installPhase
       > install: failed to access 'podget': Not a directory
```
