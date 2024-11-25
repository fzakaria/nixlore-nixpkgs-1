From: "Mj-q8" <Mj-q8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Mon, 25 Nov 2024 08:16:11 +0000
Message-ID: <357052.rc1856056841@nixpkgs.nixlore.dev>
In-Reply-To: <357052.rc1855553572@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.rc1855553572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1856056841
X-GitHub-Login: Mj-q8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -136,12 +136,12 @@ in stdenv.mkDerivation rec {
> [...]
> +    appendToVar sconsFlags "CC=$CC"
> +    appendToVar sconsFlags "CXX=$CXX"
>    '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> -    sconsFlags+=" AR=$AR"
> +    appendToVar sconsFlags "AR=$AR"
>    '' + lib.optionalString stdenv.hostPlatform.isAarch64 ''
> -    sconsFlags+=" CCFLAGS='-march=armv8-a+crc'"
> +    appendToVar sconsFlags "CCFLAGS='-march=armv8-a+crc'"

Hello, I got a problem with the processor, entering, and in some cases, I don't understand, I'm new in the subject, I don't understand the status of the text. I want you to explain to me what the problem is
