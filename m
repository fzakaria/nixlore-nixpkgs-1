From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: auto-multiple-choice needs imagemagick
Date: Mon, 12 Feb 2024 09:38:08 +0000
Message-ID: <288249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288249
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a specific pdf file, auto-multiple-choice fails to match some scanned result in the data capture step. AMC fails to put the scanned pages in portrait mode. Enabling the debug logs, I can find this error :

```
[ 566758,   1.15] WARNING: undefined image orientation for /tmp/79DzJZiKON/2024-02-12-10-08-25.pdf-page-057-056.jpg
Can't exec "identify": No such file or directory at /nix/store/x1sfa6iacpmh3rc7b85zwjck7s51hq58-auto-multiple-choice-1.6.0/lib/perl/AMC-getimages.pl line 132.
[ 566758,   1.15] CMD: identify -format %w,%h
```

It seems the `identify` program (from imagemagick) is used to correctly identify whether the scanned results are in portait or landscape mode, and auto-multiple-choice does not depend on imagemagick.

Using a shell with both AMC and imagemagick fixed the problem for me, but the package needs to be fixed.


### Notify maintainers

@thblt 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.4166.20f65b86b648`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(remy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288249
