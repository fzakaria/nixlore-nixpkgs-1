From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk2, gtk3: add some key reverse-dependencies to `passthru.tests`
Date: Sun, 21 Jul 2024 18:00:33 +0000
Message-ID: <328946.rc1685786934@nixpkgs.nixlore.dev>
In-Reply-To: <328946.patch.ea10988d6658@nixpkgs.nixlore.dev>
References: <328946@nixpkgs.nixlore.dev> <328946.patch.ea10988d6658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328946#discussion_r1685786934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -238,7 +244,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      };
> -    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    tests = {
> +      inherit
> +        clutter
> +        gtk-sharp-3_0
> +        gtkmm3
> +        gtkspell3

All the packages except for `gtkmm3` are dead.
