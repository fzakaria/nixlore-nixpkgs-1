From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 10:04:15 +0000
Message-ID: <337548.rc1872974499@nixpkgs.nixlore.dev>
In-Reply-To: <337548.rc1872656033@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev> <337548.rc1872656033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1872974499
X-GitHub-Login: YoshiRulz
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

`assetripper-gui` or maybe `assetripper-web`? There's no CLI in upstream, but I have [a small patch](https://github.com/YoshiRulz/AssetRipper/commit/c6221ea0d73585eb538f850f805d68ee1558b5de.patch) to add one, was going to suggest that for Nixpkgs.
