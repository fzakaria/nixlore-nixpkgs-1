From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 18:26:17 +0000
Message-ID: <287364.rc1503108875@nixpkgs.nixlore.dev>
In-Reply-To: <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503108875
X-GitHub-Login: Mindavi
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

It's just a gut feeling, but I think people may look at the first thing in tests here and assume that's the way to do it. So I'd put these last to put the 'good' examples at the top.
