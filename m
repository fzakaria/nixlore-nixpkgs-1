From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 05 Jul 2024 15:21:20 +0000
Message-ID: <318702.rc1666926902@nixpkgs.nixlore.dev>
In-Reply-To: <318702@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1666926902
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/debase/default.nix b/pkgs/applications/version-management/debase/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  buildInputs = [
> +    libgit2
> +  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk_11_0.frameworks.Foundation;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp build-${if stdenv.isDarwin then "mac" else "linux"}/release/debase $out/bin

```suggestion
    install -Dm755 build-${if stdenv.isDarwin then "mac" else "linux"}/release/debase $out/bin
```
