From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: Add opencv 4.7.0 compatibility soname's
Date: Mon, 04 Mar 2024 01:59:23 +0000
Message-ID: <293126.r1913259907@nixpkgs.nixlore.dev>
In-Reply-To: <293126@nixpkgs.nixlore.dev>
References: <293126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293126#pullrequestreview-1913259907
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work with a quick

```nix
let
  patchedPkgs =
    import (pkgs.applyPatches {
      src = pkgs.path;
      patches = [
        (pkgs.fetchpatch {
          url = "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/293126.patch";
          hash = "sha256-JWgxRJKgPxNeTI0W3Ts2WDfLIHfSM90aCVXwhzP/0zY=";
        })
      ];
    }) {};
  citrixWorkspace = patchedPkgs.citrix_workspace;
in
  …
```

and `sudo NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild switch`. Thank you!

Update: That is, in an X11 GNOME session I'm able to use remote desktop normally.

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
