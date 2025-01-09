From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Thu, 09 Jan 2025 21:09:39 +0000
Message-ID: <303865.rc1909435911@nixpkgs.nixlore.dev>
In-Reply-To: <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.patch.c4017485fe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1909435911
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +        --replace-fail "SOURCE_GIT_VERSION" "${finalAttrs.version}"
> +
> +      mkdir -p $out/Applications/SourceGit.app/Contents/MacOS
> +      ln -s $out/bin/SourceGit $out/Applications/SourceGit.app/Contents/MacOS/SourceGit
> +    '';
> +
> +  meta = {
> +    changelog = "https://github.com/sourcegit-scm/sourcegit/releases/tag/${finalAttrs.src.tag}";

This would break if someone overrides the package with a `src` that doesn't have a `tag`

Maybe that's not an issue, because `meta.changelog` is probably only read for in-tree packages, and is likely unused for out-of-tree overrides.

I think using `"v${finalAttrs.version}"` would be ok though.
