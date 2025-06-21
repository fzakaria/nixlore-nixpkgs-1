From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: do not log /etc/os-release read error
Date: Sat, 21 Jun 2025 14:06:56 +0000
Message-ID: <415392.rc2160047062@nixpkgs.nixlore.dev>
In-Reply-To: <415392.rc2159866881@nixpkgs.nixlore.dev>
References: <415392@nixpkgs.nixlore.dev> <415392.rc2159866881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415392#discussion_r2160047062
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/do-not-read-os-release.patch b/pkgs/development/compilers/flutter/patches/do-not-read-os-release.patch
> @@ -0,0 +1,19 @@
> [...]
> +-      try {
> +-        final String osRelease = _fileSystem.file(osReleasePath).readAsStringSync();
> +-        prettyName = _getOsReleaseValueForKey(osRelease, prettyNameKey);
> +-      } on Exception catch (e) {
> +-        _logger.printTrace('Failed obtaining PRETTY_NAME for Linux: $e');
> +-        prettyName = '';
> +-      }
> ++      prettyName = 'Nix';

@emaryn So it is better to set to an empty string? Or to keep the original code and just remove the `_logger.printTrace` call? Or remove the log call but set to "Nix"?

Regarding macos, in that case it would still be built by nix. Nix is not the same as nixos, so maybe it is fine to keep "Nix" in a build for Macos. This string then goes to some places like "About" tab or `--version` output and it makes sense to preserve the fact that it is a Nix build in case this string is copied by a user and included into a report to upstream developers. So they knew where that particular package originated from.
