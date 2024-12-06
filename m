From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 06:11:47 +0000
Message-ID: <337548.rc1872656033@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1872656033
X-GitHub-Login: UlyssesZh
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

This executable name is a bit too unconventional to be used as the name of the main program. Maybe use `ln -s` to create an executable at `$out/bin/AssetRipper` that links to the built executable instead?
