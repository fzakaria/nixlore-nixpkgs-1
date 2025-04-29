From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password-gui: 1Password changed the distribution URL and deleted old versions
Date: Tue, 29 Apr 2025 21:46:09 +0000
Message-ID: <402919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402919
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream [recently published version 8.10.74](https://releases.1password.com/linux/8.10/#1password-for-linux-8.10.74) for both Linux and Darwin. As one of the maintainers of `1password-gui` I proceeded running [misc/1password-gui/update.sh](https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/misc/1password-gui/update.sh) after updating `version.json` in the same directory, only to see the 404 errors.

## No version information in the URL anymore
It looks like they changed the tar ball URLs that [mk_url()](https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/misc/1password-gui/update.sh#L9-L30) function of `update.sh` employed, in such a way that there's no way to request a particular version of the release, the only available version is whatever is the latest, under `1password-latest.tar.gz`. Version information is no longer in the URL, so there's no deterministic URL for a particular release.

e.g.
As the current stable release is 8.10.74, what would be:
 - `https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.10.74.x64.tar.gz`
became
- `https://downloads.1password.com/linux/tar/stable/x86_64/1password-latest.tar.gz`


## Older versions are no longer accessible
The change isn't only for the latest version, but the older release URLs are all gone too. This breaks all the branches for us, including unstable. 

## No changes to Darwin distribution files
This change seems to affect Linux tarballs only.
Both the latest release's zip files for amd64 and arm64 are available at the URLs we'd expect them to be:
- https://downloads.1password.com/mac/1Password-8.10.74-x86_64.zip
- https://downloads.1password.com/mac/1Password-8.10.74-aarch64.zip

Similarly the older versions of Darwin releases for 8.10 series, at least going back up to 8.10.20, released Dec 2023, them seem to be up as well.

## What's next?
Through some industry acquaintances I reached out to folks at 1Password regarding the change. I will update this issue when I receive a response and hopefully a workable solution.

I'm going to reach out to their support@, referring this task too.

/cc other maintainers: @khaneliman, @timstott, @savannidgerinel @sebtm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402919
