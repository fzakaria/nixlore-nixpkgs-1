From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:26:07 +0000
Message-ID: <346043.rc1786937256@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786937256
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -542,119 +578,105 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
>          # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
>          cmake = self.cmakeMinimal;
> -        cmakeMinimal = super.cmakeMinimal.overrideAttrs (old: {
> -          buildInputs = old.buildInputs ++ [ self.darwin.CF ];
> -        });
> +
> +        # Use libiconvReal with gettext to break an infinite recursion.
> +        gettext = super.gettext.override { libiconv = super.libiconvReal; };

Correct. libiconvReal is GNU libiconv. The lack of support for some Unicode stuff doesn’t matter for getting past stage 1 in the bootstrap.
