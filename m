From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: increase tests timeout to 300 seconds
Date: Sat, 31 May 2025 10:25:21 +0000
Message-ID: <409346.rc2117684396@nixpkgs.nixlore.dev>
In-Reply-To: <409346.rc2117559886@nixpkgs.nixlore.dev>
References: <409346@nixpkgs.nixlore.dev> <409346.rc2117559886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409346#discussion_r2117684396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "HOME=$TMPDIR"
>      )
>      env "''${testEnvironment[@]}" ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run"} \
> -      meson test --print-errorlogs
> +      meson test --timeout-multiplier 10 --print-errorlogs

Right. Would be interesting to see if we can use the [`--wrapper` argument](https://mesonbuild.com/Unit-tests.html#other-test-options) to avoid the need for the custom phase.
