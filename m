From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Thu, 21 Nov 2024 21:02:56 +0000
Message-ID: <356873.rc1852902495@nixpkgs.nixlore.dev>
In-Reply-To: <356873.r2452710757@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.r2452710757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1852902495
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,217 @@
> [...]
> +    postPatch =
> +      ''
> +        rm Cargo.lock
> +        cp --no-preserve=mode ${./Cargo.lock} Cargo.lock
> +
> +        # Manually apply program version in place of Git autodetection.
> +        substituteInPlace gui/vite.config.ts \
> +          --replace-fail 'const versionTag = "";' 'const versionTag = "v${version}";'

I think you can just include this in the patch, but let the line be
```
const versionTag = "@version@";
```

Then wrap the patch file with `pkgs.replaceVars`:
```nix
  patches = [
    (replaceVars ./gui-no-git.patch {
      inherit version;
    })
  ]
```
