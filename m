From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Tue, 16 Jul 2024 16:30:58 +0000
Message-ID: <326430.rc1679723420@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1676972957@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1676972957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1679723420
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
> @@ -15,16 +15,25 @@ let
> [...]
> +    source=${lib.fileset.toSource {
> +      root = ./.;
> +      fileset = lib.fileset.unions [
> +        (./. + "/${testname}.cmdline")
> +        (./. + "/${testname}.c")
> +        (lib.fileset.maybeMissing (./. + "/${testname}.env"))
> +      ];
> +    }}

I think this is fine, I don't think much is gained from having an intermediate Nix binding (we already assign it to a bash variable here)
