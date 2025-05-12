From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Mon, 12 May 2025 21:59:38 +0000
Message-ID: <406106.c2874299171@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#issuecomment-2874299171
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't looked at this in depth, only added myself as maintainer because there was no one else at the time. But I was the one who added gpsd support initially, and someone else disabled it by default due to frequent breakages in the gpsd API for what that's worth. It seems like a fairly marginal feature not worth breaking the package on a regular basis IMO, unless someone is really on top of maintaining it.

I set `gpsdSupport ? false` as the default originally in: https://github.com/NixOS/nixpkgs/pull/258056

`gpsd` defaults to `guiSupport = true`:  https://github.com/NixOS/nixpkgs/blob/db8c5bd59837c0e80005f9484c0f3d01816a0a77/pkgs/by-name/gp/gpsd/package.nix#L20 so simply by including direwolf you end up with X11. Id like to keep this off by default since that adds a significant amount of packages which arent necessary.
