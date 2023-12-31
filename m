From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: steamlink
Date: Sun, 31 Dec 2023 23:33:14 +0000
Message-ID: <277905.c1873055312@nixpkgs.nixlore.dev>
In-Reply-To: <277905@nixpkgs.nixlore.dev>
References: <277905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277905#issuecomment-1873055312
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaict, the error originates from steam link requiring a patched qtbase (5), for reference see the [flatpak manifest for steamlink](https://github.com/flathub/com.valvesoftware.SteamLink/blob/59a69bd5f358fc28be05b7dacb281576cd655779/com.valvesoftware.SteamLink.yml#L21-L58). They also appear to apply patches the other qt dependencies.

However the nixpkgs [`libsForQt5.qtbase`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/libraries/qt-5/modules/qtbase.nix) doesn't appear to include any of the relevant KDE patches. The patches are open source so we may be able to include them via an override if required.
