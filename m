From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: make sddm a separate output
Date: Sat, 28 Oct 2023 19:07:50 +0000
Message-ID: <263855.c1783899971@nixpkgs.nixlore.dev>
In-Reply-To: <263855@nixpkgs.nixlore.dev>
References: <263855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263855#issuecomment-1783899971
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea is very good, but I think it needs some kind of standarization. That way all SDDM themes can be exported to the sddm output and if sddm is enabled it can add this output to `environment.extraOutputsToInstall`. This same approach could also be done in icon packs and other theming stuff.

I have not thought about the idea of automatically installing the sddm theme provided at the `sddm` output for every installed package which have them, when the `sddm` module is enabled. At least that is not the goal of this PR. But it may be a good idea for another PR later.

> I think `theme_sddm` is a better name tho, it's a little less ambiguous.

I think that the output name `sddm` may be good enough, because it is already part of a theme package.

What you are proposing is something in the lines of having several other outputs, like the following?

``` nix
nordic.aurorae
nordic.cinnamon
nordic.color-schemes
nordic.gnome-shell
nordic.gtk2
nordic.gtk3
nordic.gtk4
nordic.icons
nordic.konsole
nordic.kvantum
nordic.metacity
nordic.plasma
nordic.sddm
nordic.wallpapers
nordic.xfwm4
```
I am not sure if prefixing all those outputs with `theme_` would be necessary.

Outputs like those in a theme package would allow a streamlined installation, as one could choose exactly which parts of a theme is really needed.

In this example, I do not know what to do with the `index.theme` and `assets` entries of the GTK based themes.
