From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 22:08:18 +0000
Message-ID: <357152.c2486852270@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486852270
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try the following configuration to try disabling this feature?

I added the provided configuration to `graphics.nix` in my config, sadly didn't work either.

I have a bit of an idea. I'll try reverting to the commit where it was working, rebuilding, then deleting all past generations, collecting all garbage, adding the changes back, and rebuilding again to where I am now (maybe I'll update the flake again, in case it coincidentally got fixed during these few hours). Maybe the full rebuild output could have more relevant information? And besides, my generations list needs a cleanup

(edit: I ended up just reverting the commit that updated the flake.lock (aka I downgraded), meaning I am currently using NVIDIA driver 560, and Plasma now works. So yeah I think NVIDIA is definitely not the (main?) problem. I'll do the rest of my idea and come back)
