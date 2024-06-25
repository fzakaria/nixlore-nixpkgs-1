From: "small-angel" <small-angel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service configuration for keyd is missing CAP_SETGID
Date: Tue, 25 Jun 2024 22:54:20 +0000
Message-ID: <290161.c2190134225@nixpkgs.nixlore.dev>
In-Reply-To: <290161@nixpkgs.nixlore.dev>
References: <290161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290161#issuecomment-2190134225
X-GitHub-Login: small-angel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Secondly, is there any issues with the group not existing

there is a secondary application, `keyd-application-mapper`, which is optional but quite handy. it lets you reconfigure mappings per-application. the way i understand this is the group is simply for what users are allowed to send re-configuration events to the daemon. so if the group does not exist, it is impossible to

im not sure if the warning affects anything. i did not test much

> kanata ftw

very cool. i would check this out if i hadn't *just* set up keyd, haha. looks nicer since mac+windows support.

for what it is worth, i have a [local patch to the nixos module](https://github.com/paperdave/nixconfig/blob/master/modules/nixos/keyd.nix) which works for me. i could upstream the changes to a PR if that's desired (could also look at the DynamicUser issues), but i don't want to take the role of a maintainer right now.
