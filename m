From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.6_=E2=86=92_0.15.7?=
Date: Thu, 28 Nov 2024 07:48:51 +0000
Message-ID: <359303.rc1861659382@nixpkgs.nixlore.dev>
In-Reply-To: <359303.rc1861272428@nixpkgs.nixlore.dev>
References: <359303@nixpkgs.nixlore.dev> <359303.rc1861272428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359303#discussion_r1861659382
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ps:
>        with ps;
>        [
> +        # used for module detection, also recommended at runtime for 3rd party module installation
> +        luarocks

That *is* something we could setup because yes, users should be able to add modules to their environment. Typically this would be per-project so it isn't a big deal to not have this setup in the Nix package, but it would certainly be more idiomatic for Nix users for it to work that way.

However that was *not* what I was trying to accomplish here though. This is just to get the build working since `luarocks` became a compile time dependency by default in this release. It is used by the `./configure` script to check whether all the default dependencies are installed to the system properly. The configure phase could be configured to work around that task, but it was easier to just let it have it.
