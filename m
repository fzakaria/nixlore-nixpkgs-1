From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 14:07:32 +0000
Message-ID: <338480.c2322907609@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322907609
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think /etc/systemd/user is a system level config. Unprivileged users can't edit it, but they can take advantage of it without declaring it in home manager.

For my use case I'm trying to avoid using the home manager module, because by name home-manager manages /home which I think /etc should be a nixos responsibility.

For ex. If I'm a sysadmin for a corporation and I'm making a bunch of devs use nixos I can enforce the user service for them if needed without adding a second input.
