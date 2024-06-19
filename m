From: "CrackTC" <CrackTC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add commandLineArgs
Date: Wed, 19 Jun 2024 00:09:51 +0000
Message-ID: <319539.c2177281473@nixpkgs.nixlore.dev>
In-Reply-To: <319539@nixpkgs.nixlore.dev>
References: <319539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319539#issuecomment-2177281473
X-GitHub-Login: CrackTC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find it odd that the same electron binary needs different GPU configurations depending on the (JS) application it is running.

I noticed that some of them have a bundled electron binary, some of them use the one in nixpkgs. And you're right, obsidian is the latter, for which we can simply add flags to the shared electron binary. But wayland support is just one of the things I'm trying to achieve. There are other things I have come across that vary between application, such as scale factor and proxy related flags.

> while this is an easy change to make, undoing it in the future will be a break for anyone relying on it.

Sorry I hadn't thought of this. I'm not quite sure in which case we will undo it in the future, if electron changes certain flags we can just update the value of `commandLineArgs`. And there are applications that already use this argument, so I think it's safe to assume that they will continue to use it.

> For Nix newbies, this may be quite unexpected behaviour.

The nixos wiki mentions that we can add ozone flags to electron apps globally via `environment.sessionVariables.NIXOS_OZONE_WL = "1";`, so if someone has added this variable, they should know what they're doing. Also, in the case some apps are broken because of the presence of `NIXOS_OZONE_WL` (probably those bundled with outdated electron), we can easily opt out with the help of `commandLineArgs`.
