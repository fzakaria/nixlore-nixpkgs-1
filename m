From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 18:51:11 +0000
Message-ID: <316252.rc1624906017@nixpkgs.nixlore.dev>
In-Reply-To: <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1624906017
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ukKlypGY0+xsci/loAnf0Sz5K+82gVzkb+KnZ139cIA=";
> +    leaveDotGit = true; # needed by build.rs
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdks.frameworks.IOKit;

Maybe add a blank line between `buildInputs` and `cargoLock`? Apologies for not including in my previous suggestion.
```suggestion
  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdks.frameworks.IOKit;
  
```
