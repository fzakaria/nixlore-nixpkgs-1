From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinact: init at 0.1.2
Date: Wed, 18 Oct 2023 05:12:52 +0000
Message-ID: <261397.rc1363190794@nixpkgs.nixlore.dev>
In-Reply-To: <261397.rc1361054588@nixpkgs.nixlore.dev>
References: <261397@nixpkgs.nixlore.dev> <261397.rc1361054588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261397#discussion_r1363190794
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pinact/default.nix b/pkgs/development/tools/misc/pinact/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGo120Module
> +, testers
> +, pinact
> +}:
> +
> +buildGo120Module rec {

> > suggestion: instead of `rec`, use `let ... in` bindings.
> 
> Why?

This was a [suggestion](https://conventionalcomments.org/), hence the prefix.

- I find `let ... in` or `finalAttrs:` clearer/easier to read than recursive attrsets.
- `rec` can sometimes lead to problems. Not in this case, but avoiding its use in general makes it less likely that Nix newcomers will copy it.
