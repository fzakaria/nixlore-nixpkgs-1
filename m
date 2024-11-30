From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sat, 30 Nov 2024 09:23:25 +0000
Message-ID: <359451.rc1864182332@nixpkgs.nixlore.dev>
In-Reply-To: <359451.rc1861856906@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev> <359451.rc1861856906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#discussion_r1864182332
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apacheAnt/package.nix b/pkgs/by-name/ap/apacheAnt/package.nix
> @@ -18,64 +19,27 @@ stdenv.mkDerivation rec {
> [...]
> -          -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
> -          org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
> -          -cp "\$CLASSPATH" "\$@"
> -      EOF
> -
> -      chmod +x $out/bin/ant
> +      # Wrap the wrappers.
> +      for wrapper in ant runant.py runant.pl; do

They would go in `buildInputs`. But at least perl ends up in the default system PATH anyhow.
