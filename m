From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 18:42:20 +0000
Message-ID: <334924.rc1718845653@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1718824747@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1718824747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718845653
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -33,4 +33,5 @@ recurseIntoAttrs {
>      inherit (references) samples;
>    };
>    writeTextFile = callPackage ./write-text-file.nix {};
> +  addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};

I wonder if you could use the nixosTests infrastructure instead, and do the Nix build on a VM which was guaranteed not to have network connectivity out... then scrape the build output for the whole nixosTest derivation using something like [`testBuildFailure`](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure) to see the appropriate incantations are added.

Even better would look like a second VM which connected to the first through the SSH connection to prove the end-to-end workflow was successful. We have a couple of those in the nixosTest world, especially in the networking tests.
