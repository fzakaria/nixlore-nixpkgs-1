From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: init at 0-unstable-2024-09-27
Date: Wed, 16 Oct 2024 23:06:21 +0000
Message-ID: <348146.rc1803894544@nixpkgs.nixlore.dev>
In-Reply-To: <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
References: <348146@nixpkgs.nixlore.dev> <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348146#discussion_r1803894544
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "cosmic-wallpapers";
> +    rev = "refs/tags/epoch-${finalAttrs.version}";
> +    hash = "sha256-t98ZDmazsPxXNXI4cNDkIo61/eKQaJg9lZa4CsfX00g=";
> +  };
> +
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +
> +  passthru.updateScript = nix-update-script { };

You're going to want `extraArgs = [ "--version-regex" "epoch-(.*)" ];` if you want nix-update to not immediately heck up the version

Also once again, if you are going to copy/paste from <https://github.com/lilyinstarlight/nixos-cosmic> that is alright, but please follow the license terms (which would include attribution that must be distributed with this file)
