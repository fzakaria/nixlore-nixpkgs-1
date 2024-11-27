From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: backport upstream fix for static builds
Date: Wed, 27 Nov 2024 10:30:02 +0000
Message-ID: <359466.rc1860410471@nixpkgs.nixlore.dev>
In-Reply-To: <359466.rc1859774762@nixpkgs.nixlore.dev>
References: <359466@nixpkgs.nixlore.dev> <359466.rc1859774762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359466#discussion_r1860410471
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-1dG11Q7kotDReHW8aua9an1bNNlVfqhHo5+uxTH6qgo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Most of this seems pretty irrelevant to my PR?  Having a template is okay, but it would be nice to at least cut out the irrelevant bits when you use it.

I think it's better to set the name of the patch than have a comment, because the name also shows up when building, and reviews in the past have suggested changing things in this direction (comment to name).
