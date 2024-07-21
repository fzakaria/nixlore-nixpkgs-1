From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk2, gtk3: add some key reverse-dependencies to `passthru.tests`
Date: Sun, 21 Jul 2024 18:12:13 +0000
Message-ID: <328946.rc1685788624@nixpkgs.nixlore.dev>
In-Reply-To: <328946.rc1685786934@nixpkgs.nixlore.dev>
References: <328946@nixpkgs.nixlore.dev> <328946.rc1685786934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328946#discussion_r1685788624
X-GitHub-Login: risicle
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

We'd still prefer they didn't break though, right? There are still quite a few packages depending on them..

If you have some better suggestions, please add them. I tend to aim for highly-depended-upon packages here, hence going for libraries rather than applications.
