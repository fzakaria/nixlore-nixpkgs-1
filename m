From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 11:48:32 +0000
Message-ID: <337781.c2346073139@nixpkgs.nixlore.dev>
In-Reply-To: <337781@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#issuecomment-2346073139
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox-based browsers use [wrapFirefox](https://github.com/NixOS/nixpkgs/blob/bf038bd724982de67a2ee9a6b2f1fcb7d6a87bd7/pkgs/applications/networking/browsers/firefox/wrapper.nix) to provide dependencies which don't need to be built with the package among other stuff. We don't need to update the main package for this to happen. If these dependencies were part of the main derivation, any update to them would lead to a full rebuild of Firefox, which is pretty resource-intensive and unnecessary.

Any change to other things will also cause a rebuild. For example, when we need to add an env variable or change runtime options/flags to work around an issue or enable/disable a feature.

It's probably not gonna be an issue at the moment, but it's good to keep this in mind.

Other examples:

- [kakoune](https://github.com/NixOS/nixpkgs/blob/4b99e902fb8f58d27a4c41cce94c4ad89aaced9b/pkgs/applications/editors/kakoune/wrapper.nix)
- [libreoffice](https://github.com/NixOS/nixpkgs/blob/bf038bd724982de67a2ee9a6b2f1fcb7d6a87bd7/pkgs/applications/office/libreoffice/wrapper.nix)
- [mpv](https://github.com/NixOS/nixpkgs/blob/bf038bd724982de67a2ee9a6b2f1fcb7d6a87bd7/pkgs/applications/video/mpv/wrapper.nix)
- [yazi](https://github.com/NixOS/nixpkgs/blob/bf038bd724982de67a2ee9a6b2f1fcb7d6a87bd7/pkgs/by-name/ya/yazi/package.nix)
