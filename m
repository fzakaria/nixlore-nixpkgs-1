From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 23:03:15 +0000
Message-ID: <421125.rc2350292665@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2350288431@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2350288431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2350292665
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -153,12 +175,15 @@ lib.makeOverridable (
>        // passthruAttrs
>        // {
>          inherit name;
> +      }
> +      # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
> +      // lib.optionalAttrs (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) {

I don't think it matters since I'm not going to be consuming the pURLs until at least a couple weeks after this PR gets merged. I evaled it just not and got:
```
nix-repl> legacyPackages.x86_64-linux.python312.pkgs.boto3.src.meta.identifiers.purl
"pkg:github/boto/boto3@1.40.4"
```
