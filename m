From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 09 Oct 2025 14:18:28 +0000
Message-ID: <421125.rc2416970971@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2416970971
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -47,11 +46,25 @@ lib.makeOverridable (
>        meta
>        // {
>          homepage = meta.homepage or baseUrl;
> +        identifiers.purlParts =

Same here
```suggestion
        identifiers = meta.identifiers or {} // {
          purlParts =
```
