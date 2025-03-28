From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 17:53:04 +0000
Message-ID: <394041.rc2019100372@nixpkgs.nixlore.dev>
In-Reply-To: <394041.patch.064432a51969@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.patch.064432a51969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019100372
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -439,6 +439,7 @@ self: super: builtins.intersectAttrs super {
>      dontCheck
>      enableSeparateBinOutput
>      (self.generateOptparseApplicativeCompletions [ "postgrest" ])
> +    (overrideCabal { passthru.tests = pkgs.nixosTests.postgrest; })

Another noob question. This means that when building nixpkgs, it should prefer running the nixos test in this PR instead of the postgREST test suite right?
