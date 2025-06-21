From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: do not log /etc/os-release read error
Date: Sat, 21 Jun 2025 23:03:12 +0000
Message-ID: <415392.rc2160175180@nixpkgs.nixlore.dev>
In-Reply-To: <415392.rc2159866881@nixpkgs.nixlore.dev>
References: <415392@nixpkgs.nixlore.dev> <415392.rc2159866881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415392#discussion_r2160175180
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

I updated the patch. New version removes the log line only.
Please take a look!
