From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 09 Oct 2025 14:14:37 +0000
Message-ID: <421125.rc2416956320@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2416956320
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

Here you're overriding the whole identifiers section which might contain other kinds of identifiers. As much as I would not want to have an additional merge here, we should have it.

```suggestion
          identifiers = meta.identifiers or {} // {
            purlParts = {
```
