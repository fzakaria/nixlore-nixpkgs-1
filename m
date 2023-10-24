From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: grub-locales are not versioned upstream
Date: Tue, 24 Oct 2023 09:20:28 +0000
Message-ID: <263095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263095
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grub build uses [linguas.sh](https://git.savannah.gnu.org/cgit/grub.git/tree/linguas.sh) to fetch the latest translation files from https://translationproject.org/domain/grub.html .

In the Nix package, this result is stored in a fixed-output derivation, even though the online content may change (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/grub/default.nix#L56-L71). As noted there, this means as long as the content is cached in Hydra most users won't notice a problem, but rebuilding is no longer possible.

/cc @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263095
