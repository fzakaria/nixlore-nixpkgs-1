From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 12:21:28 +0000
Message-ID: <421125.rc2419833404@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2416956320@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2416956320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2419833404
X-GitHub-Login: YorikSar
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

> CPE requires a drv.version to work properly

Technically, author could specify CPE for `src` without relying on other fields, but I see your point. We can come back to this if needed.
