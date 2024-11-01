From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Fri, 01 Nov 2024 11:16:11 +0000
Message-ID: <348025.rc1825711256@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1825711256
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -22,14 +24,64 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +Below we list some advantages of `testers.testVersion` over `versionCheckHook`:
> +
> +- `testers.testVersion` is a derivation, having access to the whole features provided by Nix and Nixpkgs
> +  - E.g. extra tools, customized programs etc.
> +- `testers.testVersion` executed in an identical environment of a consumer would, independent of the environment it was built.
> +- `testers.testVersion` can be executed without rebuilding the package, saving time especially when the rebuild takes too much time.
> +- `testers.testVersion` do not add overhead to each build, since it runs after the build, not during it.

Calling this an overhead is an overstatement IMO.
