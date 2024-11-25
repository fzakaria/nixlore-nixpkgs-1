From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Mon, 25 Nov 2024 15:17:00 +0000
Message-ID: <357052.rc1856796940@nixpkgs.nixlore.dev>
In-Reply-To: <357052.rc1855553572@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.rc1855553572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1856796940
X-GitHub-Login: ShamrockLee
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

@Mj-q8 Please stay on-topic and elaborate on your point.

If you have any questions about this issue, please let us know how it's related. If your question is related to Nix/Nixpkgs/NixOS, consider asking inside the Help category of [NixOS Discourse](https://discourse.nixos.org/c/learn/9). Otherwise, please post it in a forum related to this topic and peruse the forum rules before posting/commenting.

Please remember that most open-source projects and discussion forums are run by volunteers who devote their spare time to helping others. We are not obligated to answer other people's questions. For dedicated support, you can consult the customer service of related products or find a relevant consulting service you trust.
