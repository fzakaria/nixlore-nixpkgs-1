From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 02:35:59 +0000
Message-ID: <330589.rc1697816240@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1697791893@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1697791893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697816240
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
> @@ -2,9 +2,19 @@
> [...]
> +{ pname
> +, version
> +, src
> +, ...
> +}@args:
> +
> +{
>    buildPhase = ''

> The user provided "previous" args.buildPhase is likely a mistake.

I am not sure if we should outsmart the user here.
You argue that there is an alternative overriding route for those really interested in shooting their own feet, but arguably this is more complicated.

Eval-time warnings are nicer, given that they can be turned off for those that swear to know what they are doing.
