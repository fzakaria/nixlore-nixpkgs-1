From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eliza: init at 0-unstable-2025-02-21
Date: Tue, 18 Mar 2025 19:53:01 +0000
Message-ID: <386830.rc2001882901@nixpkgs.nixlore.dev>
In-Reply-To: <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
References: <386830@nixpkgs.nixlore.dev> <386830.patch.8cb478950261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386830#discussion_r2001882901
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    $CXX -std=c++20 -pedantic -o eliza ./src/eliza.cpp
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m555 ./eliza $out/bin

```suggestion
    install -Dm544 ./eliza $out/bin/eliza
```
