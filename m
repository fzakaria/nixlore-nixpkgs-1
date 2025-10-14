From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 15:17:58 +0000
Message-ID: <421125.rc2429574595@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2416956320@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2416956320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2429574595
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

I would rather you didn't use `recursiveUpdate` for this, because it makes many unnecessary operations that don't do much for such a simple case, but it's not critical.
