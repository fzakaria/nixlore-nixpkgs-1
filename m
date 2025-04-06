From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 20:25:42 +0000
Message-ID: <395906.rc2030259886@nixpkgs.nixlore.dev>
In-Reply-To: <395906.patch.89933df82694@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.patch.89933df82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030259886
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

Switching the fetcher to use `tag` and using `src.rev` for this actually breaks one of the unit tests because `src.rev` goes from `v17.2.0` → `refs/tags/v17.2.0` while the unit test still expects `v17.2.0` (i.e. the tag). This seems like an unspoken assumption in upstream's expectations of the version and revision ldflags.

https://gitlab.com/gitlab-org/gitlab-runner/-/blob/v17.2.0/commands/helpers/artifact_metadata_test.go?ref_type=tags#L183-194

I should just switch back to the previous threading of `version` anyways given the output looks like this on their official Ubuntu package:

```shell
$ gitlab-runner --version
Version:      17.10.1
Git revision: ef334dcc
Git branch:   17-10-stable
GO version:   go1.23.6 X:cacheprog
Built:        2025-03-26T12:24:33Z
OS/Arch:      linux/amd64
```
