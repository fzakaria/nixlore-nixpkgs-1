From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simde: init at 0.7.6
Date: Wed, 01 Nov 2023 01:34:07 +0000
Message-ID: <264701.rc1378309585@nixpkgs.nixlore.dev>
In-Reply-To: <264701.patch.6ef9394016d9@nixpkgs.nixlore.dev>
References: <264701@nixpkgs.nixlore.dev> <264701.patch.6ef9394016d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264701#discussion_r1378309585
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://simd-everywhere.github.io";
> +    description = "Implementations of SIMD instruction sets for systems which don't natively support them.";
> +    license = with licenses; [mit];
> +    platforms = platforms.unix;

This seems to build on [everything and its uncle](https://github.com/simd-everywhere/simde/tree/master#hardware), so let's expand this a bit

```suggestion
    platforms = flatten (with platforms; [
      arm
      armv7
      aarch64
      x86
      power
      mips
    ]);
```
