From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Fri, 01 Nov 2024 11:10:37 +0000
Message-ID: <348025.rc1825707673@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1821886696@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1821886696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1825707673
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,18 @@ The build will fail if `shellcheck` finds any issues.
> [...]
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +Although being very simple and naive, this test is useful:
>  
> -- Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
> -- Probable protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.
> +- It assures the main program can run.
> +- It catches dynamic linking errors, missing or malformed environment variables and other runtime errors.

> [You approved that wording before](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807456082).

Correct, I inspected your phrasing in more details and changed my mind.

> Further, I don't think this difference matters here.
> 
> `passthru.tests.version` catches errors when executed. `versionCheckHook` catches errors when executed.
> 
> The difference is `passthru.tests.version` is executed directly when called e.g. via commandline, while `versionCheckHook` is executed indirectly when the package containing it is built.

That's a big difference IMO. Of course we agree that if you'd explicitly build `passthru.tests.version` you'd catch an issue with the package, but I find it inaccurate to suggest that merely adding a `passthru.tests.version` will make any such issue be catched, because all the reasons you are already aware of from [our discussion on Discourse](https://discourse.nixos.org/t/improve-the-jdk-infrastructure-on-nixpkgs/45678/21).
