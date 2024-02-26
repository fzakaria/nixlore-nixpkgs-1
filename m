From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 19:25:07 +0000
Message-ID: <287364.rc1503180161@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503108875@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503108875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503180161
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  legacySingleReplace = testers.testEqualContents {
> +    assertion = "substitute-single-replace";
> +    actual = substituteSilent {
> +      src = builtins.toFile "source" ''
> +        Hello world!
> +      '';
> +      replacements = [

Now flipped it around to the top :)
