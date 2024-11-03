From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sun, 03 Nov 2024 16:49:55 +0000
Message-ID: <352727.c2453493537@nixpkgs.nixlore.dev>
In-Reply-To: <352727@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#issuecomment-2453493537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MattSturgeon thanks for the [pkgs.testers.testBuildFailure](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure) tip.

No problem 😁 

> I've tried to use it but seems like it doesn't like the `__structuredAttrs` check because of shell hardening.

🤔 Is it a build failure or an eval error you're testing for? `testBuildFailure` can only handle build failures; eval errors will still leak through.


> Should I wrap the call in 
> ```
> runCommand "example" {
>   failed = testers.testBuildFailure (....
> } ''
>   grep -F 'failing though' $failed/testBuildFailure.log
>   [[ 3 = $(cat $failed/testBuildFailure.exit) ]]
>   touch $out
> ''
> ```
> as presented in the doc ?
> 

That's what we do [in nixvim](https://github.com/nix-community/nixvim/blob/main/tests/failing-tests.nix); pass the failing derivation into another test that can assert it failed in the expected way.
