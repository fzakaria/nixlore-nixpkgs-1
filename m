From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 23:30:16 +0000
Message-ID: <287364.rc1506796665@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503423896@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503423896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1506796665
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  substitutions = testers.testEqualContents {
> +    assertion = "substitutions-spaces";
> +    actual = substitute {
> +      src = builtins.toFile "source" ''
> +        Hello world!
> +      '';
> +      substitutions = [
> +        "--replace-fail"

Agreed! I'd rather not bother trying to verify those for now.
