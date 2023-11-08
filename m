From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: adopt and refactor
Date: Wed, 08 Nov 2023 15:25:41 +0000
Message-ID: <266279.rc1386799831@nixpkgs.nixlore.dev>
In-Reply-To: <266279.rc1386770271@nixpkgs.nixlore.dev>
References: <266279@nixpkgs.nixlore.dev> <266279.rc1386770271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266279#discussion_r1386799831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worker/package.nix b/pkgs/by-name/wo/worker/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      files easy with full keyboard control, also assisting in finding files and
> +      directories by using history of accessed directories, live filtering, and
> +      access to commands by using the keyboard.
> +    '';
> +    license = with lib.licenses; [ gpl2Plus ];
> +    mainProgram = "worker";
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    inherit (libX11.meta) platforms;

According to the docs, meta.platforms is read by Hydra:

>  The list of Nix platform types on which the package is supported. Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.

And I prefer to "copy" the meta.platforms of an important dependency instead of a "hardcoded" value.
