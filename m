From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: respect the dataDir option
Date: Fri, 08 Dec 2023 08:31:20 +0000
Message-ID: <264753.c1846763511@nixpkgs.nixlore.dev>
In-Reply-To: <264753@nixpkgs.nixlore.dev>
References: <264753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264753#issuecomment-1846763511
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no 😞, I noticed after a recent update that syncthing started dumping `csrftokens.txt` & `index-v0.14.0.db` in my home directory.

This PR is a breaking change since it changes the behaviour of `dataDir`. It should've been guarded by `stateVersion` & documented. It also made into the 23.11 release.

I think the main confusion was that `dataDir` was really more of a "`homeDir`" before this change. `configDir` defaults to `${dataDir}/.config/syncthing` & if enabled as a system service, the syncthing user has it's home directory set to `dataDir`.

I'm not sure of the best approach to deal with this. We could backport a revert and redo this PR with the changes guarded by `stateVersion`, but then that could also re-break anyone who updated their configuration in response to this change.

It also looks like the NixOS wiki was also recently updated for this change: https://nixos.wiki/index.php?title=Syncthing&diff=10672&oldid=10555

> It seems like dataDir formerly was homeDir on this page and after 23.11 upgrade my nixoses started to store index-v0.14.0.db and csrftoken.txt at synced folder and this resulted in multiple confilicts
