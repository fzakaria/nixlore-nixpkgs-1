From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 06:41:20 +0000
Message-ID: <348025.rc1826915001@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826915001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -16,20 +20,73 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +Below we list some advantages of `testers.testVersion` over `versionCheckHook`:
> +
> +- `testers.testVersion` is a derivation, having access to the whole features provided by Nix and Nixpkgs
> +  - E.g. extra tools, customized programs etc.
> +- `testers.testVersion` is executed in an identical environment of a consumer would, independent of the environment it was built.
> +- `testers.testVersion` can be executed without rebuilding the package, saving time especially when the rebuild takes too long.
> +- `testers.testVersion` do not add overhead to each build, since it runs after the build, not during it.
> +  - Arguably, the overhead of `versionCheckHook` is negligible, so this point is not much a difference.g

I don't want this line to be inserted, but never the less I'll mention the `g` typo at the end.
