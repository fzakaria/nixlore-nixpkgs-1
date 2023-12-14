From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: move runtime dependencies to `pkgs.waagent`
Date: Thu, 14 Dec 2023 13:13:24 +0000
Message-ID: <269516.c1855829455@nixpkgs.nixlore.dev>
In-Reply-To: <269516@nixpkgs.nixlore.dev>
References: <269516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269516#issuecomment-1855829455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some more confusion here.

udev rules don't inherit `$PATH` either set from the surrounding Environment in the systemd service, or from a `--prefix PATH` in the `waagent` binary on its own.

In addition, the udev rules were not picked up at all, because they were in the wrong output path. 

I opened https://github.com/NixOS/nixpkgs/pull/274220 which should fix this, will undraft once I booted a VM with this.
