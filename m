From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Thu, 17 Jul 2025 08:32:52 +0000
Message-ID: <417836.rc2212685608@nixpkgs.nixlore.dev>
In-Reply-To: <417836.r3028498257@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev> <417836.r3028498257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#discussion_r2212685608
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -37,6 +37,9 @@
>  - `pytestCheckHook` now invokes the `pytest` command directly instead of using `python3 -m pytest`, preventing the current working directory of the `pytestCheckPhase` (usually the build directory) from becoming the first directory to search for modules.
>    The installed site packages directory now becomes the first directory to search for modules, and Python packages that need to test against the built and installed package no longer need to `cd` to another directory before testing.
>  
> +  In addition, `pytestCheckHook` now adds the source module into `disabledTestPaths` if they are right under the current working directory, preventing import mismatch when using the installed modules for testing.
> +  Python packages no longer need to delete the source modules before running `pytest`.

`cd $out` is a more common workaround, so I'd mention it too, and before mentioning the deletion.
