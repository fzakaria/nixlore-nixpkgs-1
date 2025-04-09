From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Wed, 09 Apr 2025 16:13:20 +0000
Message-ID: <396769.rc2035702468@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2035695386@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2035695386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2035702468
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      alsa-lib
> +      udev
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];
> +

Nope:
```sh
warning: Git tree '/home/ulysses/projects/nix/bevy_skein' is dirty
error:
       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:305:5:
          304|     in
          305|     if missingArgs == { } then
             |     ^
          306|       makeOverridable f allArgs

       … while calling the 'removeAttrs' builtin
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'nix-update-script'
       at /nix/store/ad05hkha3mdmg1sknzqx7gg0v1r8dhbx-source/package.nix:34:27:
           33|     ];
           34|   passthru.updateScript = nix-update-script {};
             |                           ^
           35|   meta = {
```
