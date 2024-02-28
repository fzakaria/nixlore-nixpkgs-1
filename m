From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 23:17:08 +0000
Message-ID: <287364.rc1506788328@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503418821@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503418821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1506788328
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
> @@ -1,14 +1,54 @@
> [...]
> +    lib.concatLists
> +    (lib.concatMapStringsSep " " lib.strings.escapeNixString)
> +  ];
> +  optionalDeprecationWarning =
> +    # substitutions is only available starting 24.05.
> +    lib.warnIf (args ? replacements && lib.isInOldestRelease 2405) ''
> +      pkgs.substitute: For "${name}", `replacements` is used, which is deprecated since it doesn't support arguments with spaces. Use `substitutions` instead:
> +        substitutions = [ ${deprecationReplacement} ];'';

I was missing a crucial part, and indeed I think what you're describing is actually what's happening, check out https://github.com/NixOS/nixpkgs/issues/291939#issuecomment-1970073507
