From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleon-cli: init at 2.0.0-unstable-2025-08-04
Date: Thu, 26 Jun 2025 17:32:31 +0000
Message-ID: <418420.rc2169556467@nixpkgs.nixlore.dev>
In-Reply-To: <418420.patch.5d9bf3bf5d2e@nixpkgs.nixlore.dev>
References: <418420@nixpkgs.nixlore.dev> <418420.patch.5d9bf3bf5d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418420#discussion_r2169556467
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/libexec
> +    cp -r ../script/* $out/libexec
> +    rm -r $out/libexec/tests
> +    rm $out/libexec/requirements.txt
> +    makeWrapper ${python3}/bin/python $out/bin/chameleon-cli \

```suggestion
    makeWrapper ${lib.getExe python3} $out/bin/chameleon-cli \
```
