From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 12:13:25 +0000
Message-ID: <331355.c2262888714@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2262888714
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we did:

```
  nexusmods-app-unfree = callPackage ../by-name/ne/nexusmods-app/package.nix {
    pname = "nexusmods-app-unfree";
    _7zz = _7zz.override { enableUnfree = true; };
  };
```

and add `pname ? "nexusmods-app"` to the package?

I don't really have a strong opinion about this.  There are various examples that support any of these methods:

```
  openocd-rp2040 = openocd.overrideAttrs (old: {
    pname = "openocd-rp2040";
    src = fetchFromGitHub {
      owner = "raspberrypi";
      repo = "openocd";
      rev = "4d87f6dcae77d3cbcd8ac3f7dc887adf46ffa504";
      hash = "sha256-bBqVoHsnNoaC2t8hqcduI8GGlO0VDMUovCB0HC+rxvc=";
      # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
      # this works out as one of the submodule sources seems to be flakey.
      fetchSubmodules = false;
    };
    nativeBuildInputs = old.nativeBuildInputs ++ [
      autoreconfHook
    ];
  });
```

```
  firefox-bin = wrapFirefox firefox-bin-unwrapped {
    pname = "firefox-bin";
  };
```

A couple of other minor things:

- I think we can drop `pkgs.` since there's a `with pkgs;` at the top
- Should we use `_7zz-rar` instead of doing the override?  If rar support is what we're looking for, then I think it matches the intent better.  Imagine there's an alternate implementation of 7zz with rar support in the future.
