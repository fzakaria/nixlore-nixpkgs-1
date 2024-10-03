From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:52:30 +0000
Message-ID: <346043.rc1786882642@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786171458@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786171458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786882642
X-GitHub-Login: reckenrode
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

I’m not following. `disallowed-packages.json` contains globs of files belonging to packages to remove from the SDK. It has globs for corecrypto (because the text-based stubs should be removed), but because `jq` is not available in the bootstrap tools to process `libSystem.tbd` to remove the references, corecrypto has to be allowed in stage 1. Once the bootstrap tools are updated, corecrypto can be removed in every stage.
