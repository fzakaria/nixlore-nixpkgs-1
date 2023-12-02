From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Sat, 02 Dec 2023 22:00:04 +0000
Message-ID: <265937.rc1412884689@nixpkgs.nixlore.dev>
In-Reply-To: <265937.rc1412871269@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.rc1412871269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1412884689
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -16,29 +16,28 @@ rustPlatform.buildRustPackage {
> [...]
> -    # Let only nix strip the binary by disabling cargo's `strip = true`, like buildRustPackage does.
> +    # Let only nix strip the binary by disabling cargo's `strip = true`, like
> +    # buildRustPackage does when not using just's setup hooks.
>      sed -i '/strip[[:space:]]*=[[:space:]]*true/s/true/false/' ./Cargo.toml
>    '';
>  
>    preBuild = ''
> +    # Used instead of justFlags because of spaces on MANIFEST_OPTS.

The only way we wouldn't have a surprising behavior here is if it is fixed, that can be fixed in the future if we eventually switch to structure args.

So IMO keep this comment here to avoid others trying to fix it later and failing is the best choice right now. But I am fine regardless, this is a community in the end and if other people find that this is useless I am also fine.
