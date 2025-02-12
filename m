From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xnec2c: clean up and improve
Date: Wed, 12 Feb 2025 08:33:16 +0000
Message-ID: <381218.rc1952197525@nixpkgs.nixlore.dev>
In-Reply-To: <381218.patch.ceb84ba454f3@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev> <381218.patch.ceb84ba454f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218#discussion_r1952197525
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
> @@ -9,16 +9,17 @@
> [...]
>  assert (!blas.isILP64) && (!lapack.isILP64);
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xnec2c";
>    version = "4.4.16";
>  
>    src = fetchurl {

```suggestion
  src = fetchFromGitHub {
    owner = "KJ7LNW";
    repo = "xnec2c";
    tag = "v${finalAttrs.version}";
    hash = "sha256-W8JwbCSXt5cjgncOzV1wltPnJxwWC6B29eaT8emIU9Y=";
  };
  ```
