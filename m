From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage does an incomplete job of wrapping executables
Date: Thu, 10 Jul 2025 02:38:39 +0000
Message-ID: <423927.c3055101521@nixpkgs.nixlore.dev>
In-Reply-To: <423927@nixpkgs.nixlore.dev>
References: <423927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423927#issuecomment-3055101521
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross-posting without mentioning you did so is a bit gauche.

I thought about mentioning it, but I wasn't sure it would drag in even worse drama, given the tenor of that thread.

> [As mentioned on discourse](https://discourse.nixos.org/t/trying-to-diagnose-a-couple-bits-of-weirdness-in-my-derivation-of-my-python-module/66459/4?u=waffle8946), the standard way to handle this is ...

I'll be blunt, what I saw on the Discourse didn't look like a standard approach. It just looked like stuff said by a couple of guys who may or may not have known what they were talking about.

As I said there, the NixPkgs documentation seemed to indicate that `wrapGAppsHook*` and `wrapGAppsNoGuiHook` were designed for apps that were part of the GTK/GNOME ecosystem. There was no indication that they were meant for things outside that context. The closest thing that seemed relevant was the [Namespace Gdk not available](https://wiki.nixos.org/wiki/Packaging/Quirks_and_Caveats#Namespace_Gdk_not_available) section from the "Packaging/Quirks and Caveats" of the NixOS wiki, and even there, it still referenced GTK.

For all I knew, applying `wrapGAppsHook*` or `wrapGAppsNoGuiHook` outside of that context could have been misusing them.
