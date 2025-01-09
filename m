From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Thu, 09 Jan 2025 23:00:24 +0000
Message-ID: <303865.rc1909564045@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1909435911@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1909435911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1909564045
X-GitHub-Login: TomaSajt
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

The same could be said for using `src.rev` as well, and that's pretty common

IMO it's fine, since we're not evaling `meta` anyways.
