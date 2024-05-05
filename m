From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle: reinit at 1.0.0-rc.8
Date: Sun, 05 May 2024 16:35:20 +0000
Message-ID: <309050.c2094870319@nixpkgs.nixlore.dev>
In-Reply-To: <309050@nixpkgs.nixlore.dev>
References: <309050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309050#issuecomment-2094870319
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some quick testing on `aarch64-darwin`, and it works great. I managed to push an update on the radicle network without issues.

One thing that seems to be missing is the `rad web` command, used to login with the radicle frontend. This seems to happen because `rad-web` is not being built/distributed for some reason.

This led me to compare our builds from the official distribution. There's another binary missing: radicle-httpd, the frontend for a radicle seed. I guess this might make sense to provide in a separate package though.
