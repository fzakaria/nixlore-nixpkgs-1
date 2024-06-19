From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 15:53:29 +0000
Message-ID: <320999.rc1646448832@nixpkgs.nixlore.dev>
In-Reply-To: <320999.patch.9957993a93e2@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev> <320999.patch.9957993a93e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#discussion_r1646448832
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
> @@ -12,29 +12,24 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "libimobiledevice";
> -  version = "1.3.0+date=2023-04-30";
> +  version = "1.3.0-unstable-2024-05-20";
>  
>    outputs = [ "out" "dev" ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

`passthru` should be added just before `meta`.

`Phases order` is the order phases hooks are executed.

Check the order of phases:
https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases

Whenever adding attributes, consider where that attribute belongs to, and add at that point of derivation. Errors will appear in sequence when doing this. It's the order of execution.

`preAutoreconf`, `configureFlags` are out of order here. Both being `configurePhase`.

I'd add `output` just before `passhtru`.
