From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: Switch from `rec` to `finalAttrs`. Run tests.
Date: Wed, 16 Apr 2025 16:41:20 +0000
Message-ID: <396973.rc2047332186@nixpkgs.nixlore.dev>
In-Reply-To: <396973.patch.19e1f5afb110@nixpkgs.nixlore.dev>
References: <396973@nixpkgs.nixlore.dev> <396973.patch.19e1f5afb110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396973#discussion_r2047332186
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -9,32 +9,33 @@
> [...]
> +  ldflags =
> +    let
> +      ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/fleeting/nesting";
> +    in
> +    [
> +      "-X ${ldflagsPackageVariablePrefix}.NAME=nesting"
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=${finalAttrs.version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${finalAttrs.src.tag}"

https://github.com/NixOS/nixpkgs/pull/396977#discussion_r2047169573
