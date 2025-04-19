From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 19 Apr 2025 12:39:47 +0000
Message-ID: <380005.rc2051468212@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc2050593401@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc2050593401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r2051468212
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -41,6 +41,10 @@
> 
> +- Using `==` or `!=` to compare elaborated platform attrsets, such as `stdenv.hostPlatform` and `stdenv.buildPlatform`, is no longer supported and may produce a warning. In a future version, this warning will be replaced with an error. Instead, you should use the `canExecute`, `equals`, or `notEquals` functions included with platform attrsets or use `lib.systems.equals`.
> +
> +  - E.g. replace `hostPlatform == buildPlatform` with `buildPlatform.canExecute hostPlatform`.

It's one possible replacement for *some* cases, because often enough the `==` check is just trying to prevent "real cross" scenarios, where you can't execute the binaries on your build system. So for a lot of cases, this could be a better replacement, but it might not always be correct.
