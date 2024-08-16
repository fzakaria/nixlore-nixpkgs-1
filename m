From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 16 Aug 2024 13:50:38 +0000
Message-ID: <328980.rc1719874547@nixpkgs.nixlore.dev>
In-Reply-To: <328980.patch.6b4943ee6341@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.patch.6b4943ee6341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1719874547
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -94,6 +94,54 @@ Executing `nix-shell` will then drop you into an environment equivalent to the
> [...]
> + nixglhost = pkgs.callPackage "${nixglhost-sources}/default.nix" { };
> +
> + rpkgs = builtins.attrValues {
> +   inherit (pkgs.rPackages)
> +     torch;
> + };
> +
> + wrapped_pkgs = pkgs.rWrapper.override {

h'm, personally, I read `rWrapper.override` as a "wrapped interpreter" (wrapped so it knows where to find the packages), not as "wrapped packages"; e.g. I'd write `python = python3.withPackages ...`; I also saw people write `env = python3.withPackages ...`

`pkgs` makes me think of a package set, which this value is not
