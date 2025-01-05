From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 21:07:54 +0000
Message-ID: <370553.rc1903340024@nixpkgs.nixlore.dev>
In-Reply-To: <370553.patch.06f6e784b06f@nixpkgs.nixlore.dev>
References: <370553@nixpkgs.nixlore.dev> <370553.patch.06f6e784b06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370553#discussion_r1903340024
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
> @@ -35,22 +36,31 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-/p7bjeZM46DJOQ9sgtebhkNpBPj2RJYY3dMXhzHnNmg=";
>    };
>  
> +  patches = [
> +    # build tools with a build compiler
> +    ./native-tools.patch

the better way to do this is to use `@cc_for_build@` in the .patch file and then substitute here instead of in `postPatch`:
```nix
patches = [
  (substituteAll {
    src = ./native-tools.patch;
    cc_for_build = lib.getExe buildPackages.stdenv.cc;
  })
];
```

see pkgs/by-name/gn/gnome-shell/package.nix for an example
