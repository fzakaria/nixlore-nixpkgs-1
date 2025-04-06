From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 20:30:19 +0000
Message-ID: <395906.rc2030261746@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030259886@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030259886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030261746
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -31,50 +18,76 @@ buildGoModule rec {
> [...]
> +  ldflags =
> +    let
> +      ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/gitlab-runner/common";
> +    in
> +    [
> +      "-X ${ldflagsPackageVariablePrefix}.NAME=gitlab-runner"
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=v${version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.rev}"

I didn't word it very clearly. I'll be doing just that.

```nix
"-X ${ldflagsPackageVariablePrefix}.VERSION=${version}"
"-X ${ldflagsPackageVariablePrefix}.REVISION=${src.tag}"
```

It was more a comment on removing the extra `v` before the threaded version.
