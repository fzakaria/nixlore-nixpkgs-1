From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 20:20:34 +0000
Message-ID: <392471.rc2010871069@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2009388897@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2009388897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010871069
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1383,24 +1378,6 @@ in
> [...]
> -
> -    # Add magick to package.path
> -    patches = [ ./patches/image-nvim/magick.patch ];
> -
> -    postPatch = ''
> -      substituteInPlace lua/image/magick.lua \
> -        --replace-fail @nix_magick@ ${luajitPackages.magick}
> -    '';

This is where we are expecting the `luaPackages` set to work properly and need to verify it does. 

```nix
  image-nvim = prev.image-nvim.overrideAttrs (oa: {
    propagatedBuildInputs = [
      lua
      luajitPackages.magick
    ];
  });
```
