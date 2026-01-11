From: "Nik-mmzd" <Nik-mmzd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: legacy-launcher
Date: Sun, 11 Jan 2026 10:45:01 +0000
Message-ID: <336763.c3734389868@nixpkgs.nixlore.dev>
In-Reply-To: <336763@nixpkgs.nixlore.dev>
References: <336763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336763#issuecomment-3734389868
X-GitHub-Login: Nik-mmzd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On behalf of Legacy Launcher team:

Short answer: Yes, as long as the sources are not changed.

Long answer:
We are not against third-party packages created from official sources, but running our launcher from locally compiled files can be non-trivial. Both Flatpak and and previously existed AUR package are using blobs from our repositories.

If you're ready to compile all by yourselves:
* Official sources links: lln4.cc/source, lln4.ru/source. llaun.ch/source is legacy URL.
* You'll need libraries from `:bootstrap:collectLauncherLibsRepo` task in addition to `build` task artifacts
* You'll need to create startup script where:
  * `--targetLibFolder` is pointing to folder containing libraries from `collectLauncherLibsRepo` task
  * `--targetJar` is pointing to launcher.jar
  * All self-update features must be disabled (see https://docs.llaun.ch/en/launcher/arguments#bootstrap)
  * Launcher must be launched using `bootstrap.jar`

If you wish to provide our blobs: bootstrap.jar can be downloaded from lln4.cc/jar, see our [deb package](https://lln4.cc/ubuntu) as example
