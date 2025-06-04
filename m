From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddev: match upstream usage of git tag in ldflags version constants
Date: Wed, 04 Jun 2025 03:21:05 +0000
Message-ID: <344503.rc2125464525@nixpkgs.nixlore.dev>
In-Reply-To: <344503.patch.428d4f06ad0e@nixpkgs.nixlore.dev>
References: <344503@nixpkgs.nixlore.dev> <344503.patch.428d4f06ad0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344503#discussion_r2125464525
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -27,8 +27,8 @@ buildGoModule rec {
>  
>    ldflags = [
>      "-extldflags -static"
> -    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=${version}"
> -    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=${version}"
> +    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=${src.rev}"
> +    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=${src.rev}"

This code is a `rev -> tag` drive-by PR away from breaking

```suggestion
    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=v${version}"
    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=v${version}"
```
