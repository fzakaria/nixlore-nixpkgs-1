From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 06:40:49 +0000
Message-ID: <348025.rc1826914906@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1825711256@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1825711256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826914906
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

> Objectively the overhead of testVersion is zero.
> 
> I will add an extra bullet.

Your insistence on being so accurate is a bit tiring, not only for me as a reviewer, but mostly to the readers. If a reader really wishes to get into all the details, they can read the source code. 99% percent of users won't complain about the docs not mentioning the (lack of) "overhead" of (`testVersion`) `versionCheckHook`.
