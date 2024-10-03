From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:42:51 +0000
Message-ID: <346043.rc1786155755@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786155755
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildPhase =
> +    super.buildPhase or ""
> +    + ''
> +      # Packages should not be using corecrypto, which can’t be distributed.
> +      echo "Removing the following dylibs from the libSystem reexported libraries list: ${lib.escapeShellArg (lib.concatStringsSep ", " removedDylibs)}"
> +      for libSystem in libSystem.B.tbd libSystem.B_asan.tbd; do
> +        test ! -e usr/lib/$libSystem && continue

When might this be the case? Is this something that will be unnecessary once macOS 11 is the baseline? If so, could you leave a comment to that effect?
