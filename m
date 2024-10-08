From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 14:45:07 +0000
Message-ID: <346680.rc1792022373@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1789470458@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1789470458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1792022373
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -1,129 +1,145 @@
> [...]
> -  x-ken-all = fetchurl {
> -    url =
> -      "https://osdn.net/projects/ponsfoot-aur/storage/mozc/x-ken-all-${zipcode_rel}.zip";
> -    sha256 = "ExS0Cg3rs0I9IOVbZHLt8UEfk8/LmY9oAHPVVlYuTPw=";
> -  };
> -
> -in clangStdenv.mkDerivation {
> +{

Yeah, it's weird. It's not only affecting `fcitx5-mozc-ut`:
```bash
$ file pkgs/by-name/fc/fcitx5-mozc/package.nix
pkgs/by-name/fc/fcitx5-mozc/package.nix: ASCII text

$ nix build .#fcitx5-mozc
error: flake 'git+file:///tmp/nixpkgs' does not provide attribute 'packages.x86_64-linux.fcitx5-mozc', 'legacyPackages.x86_64-linux.fcitx5-mozc' or 'fcitx5-mozc'

$ file pkgs/by-name/mo/mozc/package.nix
pkgs/by-name/mo/mozc/package.nix: ASCII text

$ nix build .#mozc # <- works
```
I wonder if there's a cache issue here. I also tried `nix build --no-eval-cache .#fcitx5-mozc`, but no dice.

I think I'll keep the legacy path for now, since that's what's recommended anyways:
https://discourse.nixos.org/t/ci-will-soon-enforce-pkgs-by-name-for-new-packages/38098
> There’s no need to migrate existing packages to pkgs/by-name. That will be [done automatically](https://github.com/NixOS/nixpkgs/pull/211832) as the next and final step of RFC 140.
