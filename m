From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Fri, 01 Nov 2024 00:55:49 +0000
Message-ID: <348025.rc1825318548@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1821886696@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1821886696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1825318548
X-GitHub-Login: AndersonTorres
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

[You approved that wording before](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807456082).

Further, I don't think this difference matters here.

`passthru.tests.version` catches errors when executed.
`versionCheckHook` catches errors when executed.

The difference is `passthru.tests.version` is executed directly when called e.g. via commandline, while `versionCheckHook` is executed  indirectly when the package containing it is built.
