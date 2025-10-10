From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 09:04:18 +0000
Message-ID: <421125.rc2419008691@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2416956320@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2416956320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2419008691
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -190,7 +185,15 @@ lib.makeOverridable (
>              "FETCHGIT_HTTP_PROXIES"
>            ];
>  
> -        inherit preferLocalBuild meta allowedRequisites;
> +        inherit preferLocalBuild allowedRequisites;
> +
> +        meta = meta // {
> +          identifiers.purlParts = {

as of today there are just 2 identifiers: CPE and pURL.

CPE requires a drv.version to work properly, which drv.src can not provide all the time - only pURL left.

We should try to make it as fast as possible, without supporting unnecessary use cases. If the user would like to specify a custom pURL, he should not be enabled to do this through drv.src but should set this on the drv directly which is exposed. the identifier here should be left immutable, a new use case can re-evaluate this.
