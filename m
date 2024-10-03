From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:51:29 +0000
Message-ID: <346043.rc1786171458@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786171458
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix b/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  jq,
> +  stdenv,
> +}:
> +
> +let
> +  # This can be made unconditional once jq is available in the bootstrap tools. If corecrypto is  not removed from
> +  # the umbrella framework, linking will fail in stage 1 because it can’t find the tbd.

Would like this `corecrypto` remark used as the justification for omitting it from the SDK.
