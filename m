From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: Switch from `rec` to `finalAttrs`. Run tests.
Date: Wed, 16 Apr 2025 16:42:35 +0000
Message-ID: <396977.rc2047333912@nixpkgs.nixlore.dev>
In-Reply-To: <396977.rc2047169573@nixpkgs.nixlore.dev>
References: <396977@nixpkgs.nixlore.dev> <396977.rc2047169573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396977#discussion_r2047333912
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
> @@ -6,44 +6,37 @@
> [...]
>        ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/fleeting/plugins/aws";
>      in
>      [
>        "-X ${ldflagsPackageVariablePrefix}.NAME=fleeting-plugin-aws"
> -      "-X ${ldflagsPackageVariablePrefix}.VERSION=v${version}"
> -      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.rev}"
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=${finalAttrs.version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${finalAttrs.src.tag}"

Hmm will `src.rev` always be present? If not we can just drop it since it's just for the version command output (we already have the version anyways for the version check hook).
