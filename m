From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/93] gnome: Move more packages to top-level
Date: Sun, 11 Aug 2024 14:13:30 +0000
Message-ID: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Follow up to https://github.com/NixOS/nixpkgs/pull/319659
Closes: #333437, #332210

Performed using the following script (with manual adjustments):

Details
```fish
for attr in gnome-boxes gnome-characters gnome-clocks gnome-logs gnome-maps gnome-music gnome-nettool gnome-notes gnome-power-manager gnome-sound-recorder gnome-weather polari vinagre gnome-contacts gnome-backgrounds gnome-bluetooth gnome-color-manager gnome-software gnome-remote-desktop aisleriot atomix five-or-more four-in-a-row gnome-chess gnome-klotski gnome-mahjongg gnome-mines gnome-nibbles gnome-robots gnome-sudoku gnome-taquin gnome-tetravex hitori iagno lightsoff swell-foop tali quadrapassel gnome-initial-setup gdm gnome-shell-extensions

set gnomeDefault pkgs/desktops/gnome/default.nix
set gnomeModule nixos/modules/services/x11/desktop-managers/gnome.nix
set oldDefault (EDITOR=echo nix edit -f . gnome.$attr)
set oldDir (dirname $oldDefault)
set newDir pkgs/by-name/(string sub --length 2 (basename $oldDir))
set newPackage $newDir/(basename $oldDir)/package.nix

# Get rid of explicit pnames while at it
sd "\bpname\b([^ ]| [^=])" "\"$attr\"\$1" $oldDefault
sd "\\\$\\{\"$attr\"\\}" "$attr" $oldDefault

nix run nixpkgs#nixfmt-rfc-style $oldDefault
git commit -a -m "gnome.$attr: Format with nixfmt"

# Move to by-name
git mv $oldDir/{default,package}.nix
git mv $oldDir $newDir/
sd "  $attr = .+\n\n" "" $gnomeDefault

if test $attr = "vinagre"
	sd '#### Apps \(http://ftp.acc.umu.se/pub/GNOME/apps/\)\n\n' '' $gnomeDefault
else if test $attr = "quadrapassel"
	sd '#### Games\n\n' '' $gnomeDefault
end

# Add alias
python3 -c '
import sys
from pathlib import Path

_, gnome_default_path, attr, date = sys.argv

gnome_default = Path(gnome_default_path)
lines = gnome_default.read_text().split("\n")

new_line = f"  {attr} = lib.warn \"The ‘gnome.{attr}’ was moved to top-level. Please use ‘pkgs.{attr}’ directly.\" pkgs.{attr}; # Added on {date}."

in_aliases = False
for line_no, line in enumerate(lines):
	if in_aliases:
		if new_line < line:
			break
		elif "zenity" in line:
			line_no += 1
			break
	elif "accerciser" in line:
		in_aliases = True

lines[line_no:line_no] = [new_line]

gnome_default.write_text("\n".join(lines))
' $gnomeDefault $attr (date --iso-8601)

# Update references
sd "\b$attr\b" "pkgs.$attr" $gnomeModule
if test $attr = "gnome-software"
	sd '(lib.mkIf serviceCfg.core-utilities.enable \{\n +environment.systemPackages =)\n +with pkgs.gnome;' '$1 ' $gnomeModule
else if test $attr = "quadrapassel"
	sd '(lib.mkIf serviceCfg.games.enable \{\n +environment.systemPackages = )with pkgs.gnome; ' '$1' $gnomeModule
end

# Get rid of updateScript attrPath
sed -i -E '/ +attrPath = "gnome\..+";/d' $newPackage
nix run nixpkgs#nixfmt-rfc-style $newPackage

git commit -a -m "$attr: Move from gnome scope to top-level"
end
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333917
base-commit: c1a6515e98f2a05dbcf09392fd3ccdb038e6a844
