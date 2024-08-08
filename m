From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: add missing C preprocessor dependency to wrapper
Date: Thu, 08 Aug 2024 15:53:44 +0000
Message-ID: <333090.rc1709817784@nixpkgs.nixlore.dev>
In-Reply-To: <333090.rc1708041476@nixpkgs.nixlore.dev>
References: <333090@nixpkgs.nixlore.dev> <333090.rc1708041476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333090#discussion_r1709817784
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -33,12 +42,12 @@ stdenv.mkDerivation {
> [...]
> -    EOF
> -    chmod a+x "$out/bin/fastddsgen"
> +    # Override the default start script to use absolute java path.
> +    # Make the unwrapped "cpp" available in the path, since the wrapped "cpp"
> +    # passes additional flags and produces output incompatible with fastddsgen.
> +    makeWrapper ${openjdk17}/bin/java $out/bin/fastddsgen \
> +      --add-flags "-jar $out/share/fastddsgen/java/fastddsgen.jar" \
> +      --set PATH ${lib.makeBinPath [ stdenv.cc.cc ]}

Changed to `--prefix` as suggested.
