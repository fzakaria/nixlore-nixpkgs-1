From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: increase tests timeout to 300 seconds
Date: Sat, 31 May 2025 08:38:29 +0000
Message-ID: <409346.rc2117559886@nixpkgs.nixlore.dev>
In-Reply-To: <409346.patch.84794e6b3998@nixpkgs.nixlore.dev>
References: <409346@nixpkgs.nixlore.dev> <409346.patch.84794e6b3998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409346#discussion_r2117559886
X-GitHub-Login: FliegendeWurst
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

FWIW, we did add `--timeout-multiplier 0` to the hook #356589
