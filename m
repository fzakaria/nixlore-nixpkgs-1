From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Thu, 19 Oct 2023 05:35:12 +0000
Message-ID: <261848.rc1364920419@nixpkgs.nixlore.dev>
In-Reply-To: <261848.rc1364341642@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.rc1364341642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1364920419
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
> @@ -27,32 +127,39 @@ let
> [...]
> +    lib.concatMapStringsSep "\n"
> +      (x:
> +        "ln -s ${
> +          tunedHls (getPackages version)
> +        }/bin/haskell-language-server $out/bin/${x}")
> +      (targets version);
> +
> +in stdenv.mkDerivation {

This is out-of-scope for this PR.
