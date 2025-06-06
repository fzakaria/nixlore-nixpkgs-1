From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Fri, 06 Jun 2025 17:12:09 +0000
Message-ID: <397475.c2949913429@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2949913429
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `yt-dlp` is trying to access `XDG_CACHE_HOME` when `cachedir` option is not specified, defaulting to `~/.cache`. 

https://github.com/yt-dlp/yt-dlp/blob/f37d599a697e82fe68b423865897d55bae34f373/yt_dlp/cache.py#L20

We could change the systemd service to define `XDG_CACHE_HOME` (not sure if recommended?). Could also ask upstream to pass `storage.tmp` option to `yt-dlp`.
