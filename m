From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Thu, 04 Jul 2024 19:51:40 +0000
Message-ID: <320266.rc1666031803@nixpkgs.nixlore.dev>
In-Reply-To: <320266.patch.f42d4debf076@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.patch.f42d4debf076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1666031803
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -120,9 +120,10 @@ It has two modes:
>  
>  Checks that the output from running a command contains the specified version string in it as a whole word.
>  
> -Although simplistic, this test assures that the main program can run.
> -While there's no substitute for a real test case, it does catch dynamic linking errors and such.
> -It also provides some protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.
> +NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:

For content addressed derivations, a passthru test would be preferable because it tests the executable after rewriting instead of before, and rewriting may break the executable.
