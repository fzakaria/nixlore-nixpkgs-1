From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Mon, 26 May 2025 12:15:20 +0000
Message-ID: <410796.c2909538193@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2909538193
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To my knowledge, you can't override packages with just `--arg`, but this should work:
> 
> ```
> $ nix-build --expr '(import ./. { }).ranger.override { rangerGit = true; }'
> ```
> 
> I'm not sure if these changes is applicable for Nixpkgs, but if they are:
> 
>     * `patches` may be a cleaner alternative for `substituteInPlace` for the specific `videoThumbnailSupport` use case. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
> 
>     * If you're still going with `substituteInPlace`, use the [new options](https://github.com/NixOS/nixpkgs/pull/260776), specifically `--replace-fail`.
> 
>     * Tweak the attribute name for the unstable version. `rangerGit` could be reworded as `unstableVersion`.
> 
>     * [Use proper commit naming](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). For example, `ranger: add option to use unstable Git version`

Thanks! That build command worked.

I opted to just stick to `substituteInPlace` with the `--replace-fail`. `patches` sounds a bit for bug fixes.
