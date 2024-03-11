From: "arsfeld" <arsfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Mon, 11 Mar 2024 16:39:55 +0000
Message-ID: <294588.c1988895035@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1988895035
X-GitHub-Login: arsfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do the permissions inside `/mnt/data/files/Nextcloud` look like right now? And which user is `8675309` supposed to be? I thought 65535 is the upper bound?
> 
> Seems like systemd-tmpfiles doesn't like it if you try to make such changes if the parent directory isn't owned by root: [systemd/systemd#19618](https://github.com/systemd/systemd/issues/19618)

Yeah, that was it, changing the ownership of `/mnt/data/files` to be owned by root worked, it was owned 8675309 before. No idea where this '8675309' user came from, I've used this dataset in other systems before, so maybe a leftover.

Is this still a bug though? Maybe there should be a warning in the docs about it?
