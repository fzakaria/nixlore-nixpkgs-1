From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 23:33:31 +0000
Message-ID: <287364.rc1506798841@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503428510@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503428510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1506798841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    actual = substituteSilent {
> +      src = builtins.toFile "source" ''
> +        Hello world!
> +      '';
> +      # Not great that this works at all, but is supported
> +      replacements = [
> +        "--replace-fail world paul"
> +      ];

Doing some minor adjustments to highlight this more
