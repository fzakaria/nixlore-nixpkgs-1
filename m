From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 01:44:03 +0000
Message-ID: <287364.rc1505227456@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503418821@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503418821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1505227456
X-GitHub-Login: philiptaron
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

For what it's worth, I think it's worth sending a message _now_ to users _in 24.05 pre-release_ that they ought to migrate. I find migration _warnings_ that go off many months later to be really surprising and irritating. That's when I expect the _warning_ to transition to an error.
