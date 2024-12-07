From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Sat, 07 Dec 2024 18:08:25 +0000
Message-ID: <337548.rc1874542119@nixpkgs.nixlore.dev>
In-Reply-To: <337548.rc1872656033@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev> <337548.rc1872656033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1874542119
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asset-ripper/package.nix b/pkgs/by-name/as/asset-ripper/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  # Error: "PublishTrimmed is implied by native compilation and cannot be disabled."
> +  # We need to override the project settings and disable native AoT compilation
> +  # as this is incompatible with PublishTrimmed.
> +  dotnetInstallFlags = [ "-p:PublishAot=false" ];
> +
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "AssetRipper.GUI.Free" ];

My rationale for leaving `executables` as is to allow for the fixup phase hook to wrap the binary here:
https://github.com/NixOS/nixpkgs/blob/a01ee2f7f3e0f33f6738b6f49d24d3653a415682/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh#L84

If I set `executables = [];`, the main program does get generated in `lib` but is unable find the dotnet runtime when run from there. I am pushing a new commit that shifts the symlink-ing to `postInstall` and changes mainProgram.
Is setting `postInstall` the correct practice?
