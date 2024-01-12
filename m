From: "mprihoda" <mprihoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link correct sbtn binary for aarch64 platform
Date: Fri, 12 Jan 2024 10:35:34 +0000
Message-ID: <278672.rc1450212929@nixpkgs.nixlore.dev>
In-Reply-To: <278672.rc1441957123@nixpkgs.nixlore.dev>
References: <278672@nixpkgs.nixlore.dev> <278672.rc1441957123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278672#discussion_r1450212929
X-GitHub-Login: mprihoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
> @@ -32,7 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/share/sbt $out/bin
>      cp -ra . $out/share/sbt
>      ln -sT ../share/sbt/bin/sbt $out/bin/sbt
> -    ln -sT ../share/sbt/bin/sbtn-x86_64-${
> +    ln -sT ../share/sbt/bin/sbtn-${

You mean as the link target? There are all the binaries in the folder, for all architectures, that would not work.
