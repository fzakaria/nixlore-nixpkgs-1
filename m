From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Sun, 19 May 2024 15:46:03 +0000
Message-ID: <306716.rc1606057525@nixpkgs.nixlore.dev>
In-Reply-To: <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev> <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#discussion_r1606057525
X-GitHub-Login: SomeoneSerge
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

This is a bit involved and will eventually require refactoring... I think at this point we really should consider switching from templating to `__structuredAttrs`.
