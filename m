From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 13:32:57 +0000
Message-ID: <387294.rc1991514626@nixpkgs.nixlore.dev>
In-Reply-To: <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991514626
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -64,6 +64,9 @@ in
>      hash = info.chromium_npm_hash;
>    };
>  
> +  # Needed for header generation in electron 35 and above
> +  env.ELECTRON_OUT_DIR = lib.optionalString (lib.versions.major info.version >= "35") "Release";

The use of `env` here as is stands does not merge with the existing `env` from `chromium/common.nix`.
This regresses cross-compilation, which you may or may not care about (unsure if it even works at all anymore), and prompted you to add another commit titled `electron: Ignore unknown warning options` (959698961018b4b4a8da889ecfefeb1eb70b780a).

Instead, you want to use manual attrset merging here, like done in ce04dc5edc28423ea4cb3a63b13aa40a912e1b8f (#378988).

In particular, it should look something closer to this, using `lib.versionAtLeast` instead of `lib.versions.major` as an additional improvement:

```suggestion
  env =
    base.env
    // lib.optionalAttrs (lib.versionAtLeast info.version "35") {
      # Needed for header generation in electron 35 and above
      ELECTRON_OUT_DIR = "Release";
    };
```

For this to eval, you will have to also drop `env.NIX_CFLAGS_COMPILE` from further down below.
