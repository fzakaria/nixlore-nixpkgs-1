From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 17:38:26 +0000
Message-ID: <294532.rc1523673419@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523656697@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523656697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523673419
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf

> I don't understand what this is intended to do.

I'd argue that what it does is to return a cleaner file structure.


> Another topic I'd like to outline is whether all of this should rather be in a special output or have a usr/share/steam/compatibilitytools.d/ inside the package.

I don't think a special output (or a usr/share...) path is necessary. Steam can pick up the compat tool from the manifest directly.
