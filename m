From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlog: fix build
Date: Sat, 23 Nov 2024 11:02:44 +0000
Message-ID: <358363.rc1855172538@nixpkgs.nixlore.dev>
In-Reply-To: <358363.patch.2db55bdf7d34@nixpkgs.nixlore.dev>
References: <358363@nixpkgs.nixlore.dev> <358363.patch.2db55bdf7d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358363#discussion_r1855172538
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlog/package.nix b/pkgs/by-name/zl/zlog/package.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  preBuild = ''
> +    makeFlagsArray+=(CFLAGS="-Wno-pointer-to-int-cast -Wno-newline-eof")
> +  '';
> +
> +

~I'll suggest using the `NIX_CFLAGS_COMPILE` hammer.~ Also, is this PR actually for darwin?

```suggestion
  env.NIX_CFLAGS_COMPILE = toString (
    lib.optionals stdenv.hostPlatform.isDarwin [
      "-Wno-pointer-to-int-cast"
      "-Wno-newline-eof"
    ]
  );

```
