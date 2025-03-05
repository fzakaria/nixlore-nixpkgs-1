From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 11:19:27 +0000
Message-ID: <385393.rc1981199202@nixpkgs.nixlore.dev>
In-Reply-To: <385393.rc1981195661@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.rc1981195661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1981199202
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,34 +5,58 @@
> [...]
> +    runHook prebuild
> +
> +    ./bootstrap.sh
> +    ./felix -p Fast tyuploader
> +    ./felix -p Fast tycmd
> +    ./felix -p Fast tycommander
> +
> +    runHook postbuild

Nice catch @GaetanLepage, I missed it.

@scvalex Indeed, this should be fixed, the casing is important.

If you copied it from another derivation, it means that it should be fixed there too, but not in this PR.

Find more information in https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-phase-hooks.md (see the links pointing to their original definitions)
