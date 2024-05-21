From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.19 -> 0.5.20
Date: Tue, 21 May 2024 13:21:30 +0000
Message-ID: <312922.rc1608326280@nixpkgs.nixlore.dev>
In-Reply-To: <312922.patch.5ce766748180@nixpkgs.nixlore.dev>
References: <312922@nixpkgs.nixlore.dev> <312922.patch.5ce766748180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312922#discussion_r1608326280
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -31,14 +33,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    mv ucm $out/bin
> +    mv runtime $out/runtime
>      mv ui $out/ui
> -    wrapProgram $out/bin/ucm \
> +    mv unison $out/unison
> +    makeWrapper $out/unison/unison $out/bin/ucm \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libb2 ]} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl ]} \

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libb2 openssl ]} \
```
