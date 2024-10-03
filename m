From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:48:56 +0000
Message-ID: <346043.rc1786168132@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786168132
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # The Darwin module for Swift requires certain headers to be included in the SDK (and not just be propagated).
> +  buildPhase =
> +    super.buildPhase or ""
> +    + ''
> +      for header in '${lib.getDev libiconv}/include/'* '${lib.getDev ncurses}/include/'*; do
> +        ln -s "$header" "usr/include/$(basename "$header")"
> +      done
> +    '';

🤮 (but I don’t expect you to change this)
