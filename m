From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Thu, 31 Oct 2024 11:40:01 +0000
Message-ID: <348025.rc1824308137@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1821896191@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1821896191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1824308137
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -22,14 +24,32 @@ stdenv.mkDerivation (finalAttrs: {
>  })
>  ```
>  
> -Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
> +Note that some builders, e.g. [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), enable `doInstallCheck` by default.

> Further, the documentation of these builders should provide this information, and it is the duty of a contributor to read the documentation of that builder at least.
> If this info is not found in the docs, a bug report should be opened and the docs team should be pinged.

I agree with that. But as for:

> Hum, should this paragraph be rewritten each time a new custom builder appears? I don't think so.
> This paragraph looks like an example of builder, not a exhaustive listing.

Nowadays, the list of builders that enable `installCheck` is very small, so I don't find it exhaustive to list them. I agree that theoretically if a new builder that enables `installCheck` will be added in the future to Nixpkgs, probably no one will remember or know to add it to this "list", but I doubt that will happen TBH, from my experience with Nixpkgs.

The previous phrasing also didn't suggest that the builders mentioned is the definitive list of builders that enable `installCheck` by default. I just say that your phrasing slightly more implies that maybe many more builders are enabling `installCheck`, and that is not true.
