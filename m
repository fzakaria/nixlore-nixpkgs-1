From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 12:11:02 +0000
Message-ID: <350085.rc1817840701@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1817833673@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1817833673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817840701
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -351,14 +363,6 @@ in
> [...]
> -        StateDirectory = [
> -          "transmission"
> -          "transmission/${settingsDir}"
> -          "transmission/${incompleteDir}"
> -          "transmission/${downloadsDir}"
> -          "transmission/${watchDir}"
> -        ];
> -        StateDirectoryMode = mkDefault 750;

yes, but listing subdirs [enforces `StateDirectoryMode` on them](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html):

> Except in case of ConfigurationDirectory=, the innermost specified directories will be owned by the user and group specified in User= and Group=. If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured. As an optimization, if the specified directories are already owned by the right user and group, files and directories below of them are left as-is, even if they do not match what is requested. The innermost specified directories will have their access mode adjusted to the what is specified in RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=, LogsDirectoryMode= and ConfigurationDirectoryMode=.

Note that because `"transmission/${downloadsDir}"` is necessarily `/var/lib/transmission/Downloads`, `StateDirectoryMode` does not adjust modes of `cfg.settings.download-dir` if it's set to something else than the default `"${cfg.home}/${downloadsDir}"` (`cfg.home` being another quirk that lingers).
