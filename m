From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 01 Feb 2024 09:06:06 +0000
Message-ID: <285223.rc1474065562@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472574046@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472574046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1474065562
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> -username/groups (like nginx).
> +This is a re-export of the `fakeNss` package from Nixpkgs.
> +See [](#sec-fakeNss).
>  
>  ### shadowSetup {#ssec-pkgs-dockerTools-shadowSetup}
>  
> -This constant string is a helper for setting up the base files for managing users and groups, only if such files don't exist already. It is suitable for being used in a [`buildImage` `runAsRoot`](#ex-dockerTools-buildImage-runAsRoot) script for cases like in the example below:
> +This is a script that sets up files needed for [`shadow`](https://github.com/shadow-maint/shadow) to work (using the `shadow` package from Nixpkgs), and provides all its binaries in `PATH` to allow follow-up scripts to use them.

It only changes the `PATH` in `runAsRoot`/`fakeRootCommands`, so I think this change is incorrect. However, after re-reading I can see how "follow-up scripts" might be confusing. Do you have a suggestion for how to make it better? Couldn't think of something better yet, but I'll keep thinking about it.
