From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perforator: init at 0.0.1
Date: Tue, 10 Jun 2025 18:07:31 +0000
Message-ID: <379022.rc2138504388@nixpkgs.nixlore.dev>
In-Reply-To: <379022.patch.e778364274d9@nixpkgs.nixlore.dev>
References: <379022@nixpkgs.nixlore.dev> <379022.patch.e778364274d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379022#discussion_r2138504388
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perforator/package.nix b/pkgs/by-name/pe/perforator/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    ''
> +      mkdir -p $out/bin
> +    ''
> +    + lib.concatStrings (
> +      map (target: ''
> +        cp ./result/${target}/* $out/bin/
> +      '') targets
> +    );

```suggestion
  installPhase = ''
    runHook preInstall
    ${lib.concatStrings (
      map (target: ''
        install -Dm755 ./result/${target}/* -t $out/bin/
      '') targets
    )}
    runHook postInstall
  '';
```
