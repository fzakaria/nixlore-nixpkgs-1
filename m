From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 04:57:25 +0000
Message-ID: <404045.rc2113171234@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105764335@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105764335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113171234
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix

This is my first time using [lib.makeScope](https://noogle.dev/f/lib/makeScope), so please correct me if I'm wrong, but what I understood is that this would allow us to reference addons and compose them together:
```nix
{
  lib,
  buildAnkiAddon,
  fetchFromSourcehut,
  nix-update-script,
  adjust-sound-volume,  # <---
}:
buildAnkiAddon (finalAttrs: {
  pname = "anki-connect";
  version = "24.7.25.0";

  # ...

  postFixup = ''
    mkdir -p $out/addons/sound
    cp -R ${adjust-sound-volume}/share/anki/addons/adjust-sound-volume/* $out/addons/sound
  '';
})
```
Plus other interesting things like extending the scope with `newScope` or making overlays with `overrideScope`.

Now, whether we need this or not is definitely up to discussion, but what's really essential to me is that we split the package set into separate files, which IMO sets up a good foundation that we can iterate on.
