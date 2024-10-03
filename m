From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:52:04 +0000
Message-ID: <346043.rc1786172328@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786172328
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix b/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
> @@ -0,0 +1,32 @@
> [...]
> +  jq,
> +  stdenv,
> +}:
> +
> +let
> +  # This can be made unconditional once jq is available in the bootstrap tools. If corecrypto is  not removed from
> +  # the umbrella framework, linking will fail in stage 1 because it can’t find the tbd.
> +  disallowedPackages' = lib.importJSON ../metadata/disallowed-packages.json;

Floating this above the function arguments will allow it to be cached (though I guess it depends on how these files are imported in the first place, which I’m yet to get to).
