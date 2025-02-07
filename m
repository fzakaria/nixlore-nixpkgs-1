From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] Dolphin-mounted remote filesystems not accessible from many applications
Date: Fri, 07 Feb 2025 08:59:31 +0000
Message-ID: <379307.c2642308207@nixpkgs.nixlore.dev>
In-Reply-To: <379307@nixpkgs.nixlore.dev>
References: <379307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379307#issuecomment-2642308207
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can however replicate this issue on my computer (usecase: play video with mpv over ssh mounted via dolphin)
> 
>     1. By default enabling plasma works, as it brings in `kdePackages.kio-fuse`.
> 
>     2. Adding `kio-fuse` and rebooting does not work.
> 
>     3. Removing `kio-fuse` and rebooting fixes it again.

Hmm, that's odd, that seems like the inverse of my situation. My situation is as follows:

- With `kio-fuse` explicitly added to `systemPackages`, I can open music files in any music player on my system
- *Without* `kio-fuse` explicitly added to `systemPackages`, I can only open music files in *some* music players, presumably the ones which implement KIO support (which `mpv` seems to do)
