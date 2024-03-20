From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Verify font configuration
Date: Wed, 20 Mar 2024 07:51:23 +0000
Message-ID: <297405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297405
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently there does not seem to be any way to ensure that a font configuration is valid. For example, setting `fonts.fontconfig.defaultFonts.serif = ["DeijaVu Sans"]` (note the extra "i") will presumably break the configuration in hard-to-debug ways. It would be good if options like this were tied more strongly to the actual names of the fonts, such that these issues could be caught at build time.

A couple of ways this could be done:

- Each font in a font package could have naming information which could be referenced in the configuration, for example `pkgs.dejavu_fonts.dejavu_sans.name` or `pkgs.dejavu_fonts.names.dejavu_sans`. This would allow users to avoid magic values, but would leave open the possibility of having an invalid configuration.
- After compiling the fontconfig configuration, the builder could verify that each font referenced is valid. This would force fixing any invalid configuration, but would not (on its own) avoid magic values.

Since the above are complementary, they would both improve the situation, either singly or together.

### Steps to reproduce

See above.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598085.c75037bbf909`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297405
