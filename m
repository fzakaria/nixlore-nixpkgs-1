From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sun, 07 Sep 2025 11:20:49 +0000
Message-ID: <424406.rc2328639225@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2328639225
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-BeDhq+963G7OA164HcBJ8njfwPhRbMxPuckk7V538WI=";
> +  };
> +
> +  vendorHash = "sha256-8/SVOWMoCfeiuH2As2cC/HLRs1WQIQ4/Ko1olXDq6bo=";
> +
> +  postPatch = ''
> +    cd ./server/web/templates
> +    ${templFoks}/bin/templ generate

this will explode on cross, because you will get the `templ` from `hostPlatform`, but you need the one from `buildPlatform`. One way could be to `buildPackages.templ.overrideAttrs`, but either way this is cursed and part of the reason why we should really stop allowing `overrideAttrs` in nixpkgs...

Returns the following error on cross:
```
/nix/store/77babk4q8986raarjgv36iq50cl1m66c-stdenv-linux/setup: line 270: /nix/store/nkr1cgbw0gvpgpr1mfpkv3ybgw5zdxsq-templ-foks-aarch64-unknown-linux-gnu-0.3.833/bin/templ: cannot execute binary file: Exec format error
```
