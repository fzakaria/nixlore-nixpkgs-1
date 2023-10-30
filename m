From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guix: init module
Date: Mon, 30 Oct 2023 10:16:13 +0000
Message-ID: <264323.rc1375972294@nixpkgs.nixlore.dev>
In-Reply-To: <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
References: <264323@nixpkgs.nixlore.dev> <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264323#discussion_r1375972294
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/guix-daemon.nix b/nixos/modules/services/system/guix-daemon.nix
> @@ -0,0 +1,72 @@
> [...]
> +        default = 1;
> +        description = mdDoc ''
> +          Allow at most n build jobs in parallel. The default value is 1. Setting it to 0 means that no builds will be performed locally; instead, the daemon will offload builds (see Using the Offload Facility), or simply fail.
> +        '';
> +      };
> +
> +      extraArgs = mkOption {
> +        type = with types; listOf (coercedTo anything (x: "${x}") str);

This type is a bit weird. I see what you're going for with it being easier to write ints and so on, but I think there are better ways to do this. It doesn't make sense to put bools, attrsets and probably not lists either here, unless guix can read nix syntax in its arguments. `anything` will also accept `types.function`, which errors out on string interpolation.

Also, AFAIK string interpolation just invokes the same logic that is used in `toString`, meaning `(x: "${x}")` can be replaced with `toString`.

Maybe we could just keep it to `listOf str`? Alternatively you could look into using `lib.cli.toGNUCommandLineShell`.
