From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Fri, 24 May 2024 08:50:59 +0000
Message-ID: <306716.rc1613114585@nixpkgs.nixlore.dev>
In-Reply-To: <306716.rc1606057525@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev> <306716.rc1606057525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#discussion_r1613114585
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -199,8 +220,19 @@ in
> [...]
> +            lib.concatStringsSep " " [
> +              "--replace-fail"
> +              (addShellDoubleQuotes (lib.escapeShellArg originalDefaultPath))
> +              (addShellDoubleQuotes ''$inputsDefaultPath''${inputsDefaultPath:+:}${lib.escapeShellArg originalDefaultPath}'')
> +            ]
> +          ) originalDefaultPaths
> +        }
> +    '') sourceFilesWithDefaultPaths}

> This is a bit involved and will eventually require refactoring...

I agree.

It would be much simpler if we only had one default path in one file to patch. This could be achieved by either
1. Submit a PR upstream to improve the `defaultPath` specification. That sounds like a nontrivial fix, especially since I need to familiarize myself with Go.
2. Pick a file whose `defaultPath` most influences the choice of core privileged utilities. This requires further inspection of each `defaultPath` impact and would be prone to potential bugs.

> I think at this point we really should consider switching from templating to `__structuredAttrs`.

This requires `buildGoModule` refactoring to support `__structuredAttrs = true`, which itself would be a mass rebuild and would be non-trivial to review.

> This will assign our new "default paths" a higher priority than the FHS (`/usr/bin`) paths?

Yes. This is aligned with the current behavior. It will change in #306730.
