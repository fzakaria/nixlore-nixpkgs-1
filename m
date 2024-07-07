From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] espeak-ng: Pick mbrola voices from XDG_DATA_DIRS
Date: Sun, 07 Jul 2024 21:56:28 +0000
Message-ID: <325124.rc1667772009@nixpkgs.nixlore.dev>
In-Reply-To: <325124.patch.5f1ff0f98c9b@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev> <325124.patch.5f1ff0f98c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124#discussion_r1667772009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbrola/package.nix b/pkgs/by-name/mb/mbrola/package.nix
> @@ -1,52 +1,47 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -D Bin/mbrola $out/bin/mbrola
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    combined = runCommandLocal "mbrola-combined-${finalAttrs.version}" { inherit (finalAttrs) meta; } ''

We could make a nicer git history if we didn't include this intermediate step in the commits.
