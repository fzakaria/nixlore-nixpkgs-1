From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dont hardcode FHS paths in `makeFontsConf`
Date: Tue, 21 Nov 2023 23:38:34 +0000
Message-ID: <269082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269082
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

while using the playwright derivation (a tool to test websites UI) in a container on CI, we ended up with different results than in our nix shells. Turned out the alpine container had some embedded fonts or some fontconfig that was changing a few pixels when doing snapshots.
We tracked it down to
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
which contains the FHS paths that existed in the container.
We worked around it via a complex nix override but I think what would be better instead of hardcoding the FHS paths in  https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl owuld be to set them as default in fontDirectories in pkgs/top-level/../development/libraries/fontconfig/make-fonts-conf.nix instead. This way changing fontdirectories would remove them.
We could actually do the same for
```
       <!-- nix user profile -->
      <dir>~/.nix-profile/lib/X11/fonts</dir>
      <dir>~/.nix-profile/share/fonts</dir>
```
IMO .

### Steps to reproduce

@xworld21 last committer.

## Technical details
unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269082
