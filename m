From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Remove forcing static build on Windows
Date: Fri, 18 Oct 2024 20:30:11 +0000
Message-ID: <349540.rc1806988655@nixpkgs.nixlore.dev>
In-Reply-To: <349540.patch.c6fd18ff5e6b@nixpkgs.nixlore.dev>
References: <349540@nixpkgs.nixlore.dev> <349540.patch.c6fd18ff5e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349540#discussion_r1806988655
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -149,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
>         # For the 'urandom', maybe it should be a cross-system option
>      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
>         "--with-random=/dev/urandom"
> -    ++ lib.optionals stdenv.hostPlatform.isWindows [
> +    ++ lib.optionals buildStatic [
>        "--disable-shared"
>        "--enable-static"

```suggestion
```
