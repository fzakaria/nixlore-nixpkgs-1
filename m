From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Sun, 12 Jan 2025 20:26:58 +0000
Message-ID: <371419.rc1912530381@nixpkgs.nixlore.dev>
In-Reply-To: <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1912530381
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      mkdir -p $out/lib
> +      mkdir -p $out/include
> +      cp libzt_desktop_tray.a $out/lib/
> +      cp tray.h $out/include/
> +    '';
> +
> +    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
> +  };

Both of those should be split into their own files. (separate commits for each)

You can call upon the `src` attribute from another derivation, like so:
```nix
stdenv.mkDerivation {
  ...
  sourceRoot = "${zerotierone-desktop-ui.src.name}/tray";
  ...
}
```
This will not cause an infinite recursion because `src` is a separate derivation.
