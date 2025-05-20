From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 11:48:45 +0000
Message-ID: <408902.c2894073026@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894073026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably sound like a broken record by now, but using a bind mount is the correct way. Removing [`DynamicUser=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) is unnecessary and additionally removes various hardening options from the systemd unit.

> Refactors the prowlarr model, modeled after lidarr and other servarr modules. Adds configurable dataDir option, as well as user and group options (as with lidarr and other *arrs).

Here's the thing: All the other *arrs deal with media files. Prowlarr absolutely does not. The biggest things it stores is logfiles, but otherwise it stays below 10 MB. And the other services don't access its files, so we don't need any shared permissions. They use it via its API.

Prior art:
- https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2434054125
- https://github.com/NixOS/nixpkgs/pull/195273#pullrequestreview-1135385413
- https://github.com/NixOS/nixpkgs/pull/236428#issuecomment-1695207779
- https://github.com/NixOS/nixpkgs/pull/215817#pullrequestreview-1294759163
- https://github.com/NixOS/nixpkgs/pull/172246#pullrequestreview-1135385283
- https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
