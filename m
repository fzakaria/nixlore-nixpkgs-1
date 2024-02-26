From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 23:08:04 +0000
Message-ID: <287364.rc1503423896@nixpkgs.nixlore.dev>
In-Reply-To: <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503423896
X-GitHub-Login: philiptaron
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

Unrelated to this patch: I think `--replace-fail` is what most of the other uses of `--replace` wanted to use. Asking to replace something that doesn't exist is the sign of a rotted replacement!
