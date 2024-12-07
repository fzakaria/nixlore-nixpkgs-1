From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-sieve: init at 0.10
Date: Sat, 07 Dec 2024 11:38:05 +0000
Message-ID: <361940.rc1874402232@nixpkgs.nixlore.dev>
In-Reply-To: <361940.patch.83ef6e599442@nixpkgs.nixlore.dev>
References: <361940@nixpkgs.nixlore.dev> <361940.patch.83ef6e599442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361940#discussion_r1874402232
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/bin
> +    mv check-sieve $out/bin/check-sieve
> +    runHook postInstall
> +  '';
> +
> +  preCheck = ''
> +    substituteInPlace test/AST/util.py \
> +      --replace-warn "/usr/bin/diff" "${diffutils}/bin/diff"

```suggestion
      --replace-fail "/usr/bin/diff" "${diffutils}/bin/diff"
```
