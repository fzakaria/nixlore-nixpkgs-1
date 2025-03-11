From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 11 Mar 2025 08:36:06 +0000
Message-ID: <287923.c2713154353@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2713154353
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR description still gives an example of the alternative webui 🙂. Only difference is that MayRedwood uses the packaged vuetorrent instead of the zip.

I personally also created a media group for my downloads folder. Other applications and my personal user are also part of this group.

However, my download folder is outside of `/var/lib/qBittorrent`. If someone wants to use the default download location within `/var/lib/qBittorrent` they will not be able to access it with their user, even if they're part of the group. Reason for this is that `/var/lib/qBittorrent` has 700 permissions. Wouldn't it make more sense to use the [default 755 StateDirectory permission](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=)?
