From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kconfiglib: add patch to parse 'modules' option
Date: Mon, 02 Jun 2025 06:50:43 +0000
Message-ID: <379310.rc2120218121@nixpkgs.nixlore.dev>
In-Reply-To: <379310.patch.fca2d9634090@nixpkgs.nixlore.dev>
References: <379310@nixpkgs.nixlore.dev> <379310.patch.fca2d9634090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379310#discussion_r2120218121
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kconfiglib/default.nix b/pkgs/development/python-modules/kconfiglib/default.nix
> @@ -14,6 +15,13 @@ buildPythonPackage rec {
>      sha256 = "0g690bk789hsry34y4ahvly5c8w8imca90ss4njfqf7m2qicrlmy";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ulfalizer/Kconfiglib/pull/119/commits/3161fec0b9ff9154dbd952c3481400118fabb744.patch";

Patches from unmerged PRs should be vendored in case the PR is force-pushed to.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
