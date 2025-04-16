From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: Switch from `rec` to `finalAttrs`. Run tests.
Date: Wed, 16 Apr 2025 15:17:15 +0000
Message-ID: <396977.rc2047169573@nixpkgs.nixlore.dev>
In-Reply-To: <396977.patch.4ed78954826d@nixpkgs.nixlore.dev>
References: <396977@nixpkgs.nixlore.dev> <396977.patch.4ed78954826d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396977#discussion_r2047169573
X-GitHub-Login: 0xda157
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

might cause issues when src is overridden, see #367739
