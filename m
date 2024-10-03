From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:12:04 +0000
Message-ID: <346043.rc1786113437@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786113437
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    mkdir "$sourceRoot"
> +    for src in "''${srcs[@]}"; do
> +      destFilename=$(basename "$src")
> +      cp "$src" "$sourceRoot/''${src#*-}"
> +    done
> +
> +    runHook postUnpack
> +  '';

This would also hopefully be unnecessary if the `srcs` definition was changed to something less unwieldy.
