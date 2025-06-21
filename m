From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 11:48:54 +0000
Message-ID: <413892.rc2160015974@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2153770515@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2153770515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160015974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix
> @@ -0,0 +1,25 @@
> +/**
> +  Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).
> +
> +  A more detailed structure than a list is available in the `meta.tests` option value.
> +
> +  Example:
> +    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ nixos/modules/services/databases/postgresql.nix ]'

Changing this to `  Example usage (to be run from the Nixpkgs root):`

I think `nix-build` is generally what you want when calling this by hand, and I'm sure we can figure out that instantiate is also ok.
If we really want to make this easy, we should add a shell script wrapper with a `--dry-run` or `--eval` flag, but let's keep it simple for now.
