From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: backport upstream fix for static builds
Date: Wed, 27 Nov 2024 10:33:12 +0000
Message-ID: <359466.rc1860415267@nixpkgs.nixlore.dev>
In-Reply-To: <359466.rc1859774762@nixpkgs.nixlore.dev>
References: <359466@nixpkgs.nixlore.dev> <359466.rc1859774762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359466#discussion_r1860415267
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

IMO, it's difficult for a comment about adding a patch to say anything useful — I can't necessarily say "remove on next release", because maybe they do a release that branches off the current one and doesn't include this patch.  So all I can really say with near certainty is that this commit will be in some future release, which I'm not sure is really helpful.  WDYT?
