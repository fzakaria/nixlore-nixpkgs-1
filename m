From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/gnome: update Qt package example
Date: Sat, 19 Oct 2024 03:44:00 +0000
Message-ID: <348646.rc1807177281@nixpkgs.nixlore.dev>
In-Reply-To: <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
References: <348646@nixpkgs.nixlore.dev> <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348646#discussion_r1807177281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -155,9 +155,9 @@ There are no schemas available in `XDG_DATA_DIRS`. Temporarily add a random pack
>  
>  Package is missing some GSettings schemas. You can find out the package containing the schema with `nix-locate org.gnome.foo.gschema.xml` and let the hooks handle the wrapping as [above](#ssec-gnome-common-issues-no-schemas).
>  
> -### When using `wrapGApps*` hook with special derivers you can end up with double wrapped binaries. {#ssec-gnome-common-issues-double-wrapped}
> +### When using `wrapGApps*` hook with special derivers or hooks you can end up with double wrapped binaries. {#ssec-gnome-common-issues-double-wrapped}
>  
> -This is because derivers like `python.pkgs.buildPythonApplication` or `qt5.mkDerivation` have setup-hooks automatically added that produce wrappers with makeWrapper. The simplest way to workaround that is to disable the `wrapGApps*` hook automatic wrapping with `dontWrapGApps = true;` and pass the arguments it intended to pass to makeWrapper to another.

I do not like the formulation that hooks have setup hooks. As I understand it, derivers pull in setup hooks (derivations with `$out/nix-support/setup-hook` file), which contain individual hooks.

So it would need to be swapped – but then the first part would be a bit off. Maybe rewrite it something like this:

```suggestion
This is because some setup hooks like `qt5.wrapQtAppsHook` also wrap programs using `makeWrapper`.  Likewise, some derivers (e.g. `python.pkgs.buildPythonApplication`) automatically pull in their own setup hooks that produce wrappers.

The simplest way to workaround that is to disable the `wrapGApps*` hook automatic wrapping with `dontWrapGApps = true;` and pass the arguments it intended to pass to makeWrapper to another.
```
