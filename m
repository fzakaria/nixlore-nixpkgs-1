From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:34:52 +0000
Message-ID: <346043.rc1786941726@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786941726
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1809,287 +963,99 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> +          (sdkPackagesNoCC prevStage)
> +          {
> +            inherit (prevStage) ccWrapperStdenv;
>  
> -            signingUtils = superDarwin.signingUtils.override { inherit (selfDarwin) sigtool; };
> +            # Rebuild locales and sigtool with the new clang.
> +            darwin = super.darwin.overrideScope (
> +              _: superDarwin:

Maybe that’s why it uses them. `super` refers to the previous stage and `self` refers to the current stage. Probably should keep the names the same for the apple-sdk stuff as well for the same reason.
