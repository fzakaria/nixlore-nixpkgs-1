From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: make nodejs overridable
Date: Thu, 09 Nov 2023 12:16:48 +0000
Message-ID: <265171.rc1387920709@nixpkgs.nixlore.dev>
In-Reply-To: <265171.patch.626f252547c6@nixpkgs.nixlore.dev>
References: <265171@nixpkgs.nixlore.dev> <265171.patch.626f252547c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265171#discussion_r1387920709
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -209,6 +209,7 @@ In the default `installPhase` set by `buildNpmPackage`, it uses `npm pack --json
>  * `npmPackFlags`: Flags to pass to `npm pack`.
>  * `npmPruneFlags`: Flags to pass to `npm prune`. Defaults to the value of `npmInstallFlags`.
>  * `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `package.json`.
> +* `nodejs`: The nodejs package to build the npm package. This in turns uses the corresponding npm package shipped with the nodejs chosen.

```suggestion
* `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`. Defaults to `pkgs.nodejs`.
```

Maybe that might be slightly clearer?

Idk I'm open to alternative wordings too, it's just using "npm package" in two separate ways in this phrasing is confusing and it doesn't clearly state that it has a default value

Thanks again!
