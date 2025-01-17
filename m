From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Fri, 17 Jan 2025 12:59:53 +0000
Message-ID: <371082.rc1920156608@nixpkgs.nixlore.dev>
In-Reply-To: <371082.r2558954311@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.r2558954311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1920156608
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
> @@ -39,7 +39,10 @@ stdenv.mkDerivation {
>    buildCommand = ''
>      mkdir -p $out/nar
>  
> -    python ${./make-binary-cache.py}
> +    NUM_WORKERS="''${NIX_BUILD_CORES:-4}"
> +
> +    python ${./make-binary-cache.py} \
> +      --num-workers "$NUM_WORKERS"

```suggestion
    python ${./make-binary-cache.py} --num-workers "$NUM_WORKERS"
```
