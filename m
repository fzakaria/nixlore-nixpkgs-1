From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Mon, 26 Feb 2024 23:01:22 +0000
Message-ID: <287364.rc1503418821@nixpkgs.nixlore.dev>
In-Reply-To: <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.patch.cd5dc76d8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1503418821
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

Remind me: does this mean it will go off for NixOS unstable users who are _already_ in 24.05, or it will go off once 24.11 is cut on (say) May 31st 2024?
