From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: allow removing nix from PATH
Date: Tue, 20 Feb 2024 15:41:51 +0000
Message-ID: <289607.r1890786462@nixpkgs.nixlore.dev>
In-Reply-To: <289607@nixpkgs.nixlore.dev>
References: <289607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289607#pullrequestreview-1890786462
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR! 

I understand where you are coming from. However, I'm not sure this is a sensible way to go:

- In my experience, far from being presumptuous, having nix in path is often a necessity, as you need to provide dependencies for many workflows. Frequently, you can't rely on dynamically linked binaries that an action might install, because they just won’t work out of the box.
- I don't think we should start picking and choosing which services to deny. Users can already configure the `serviceOverrides` option to tune/harden their configuration. I'd much rather have an option to sandbox the runner through a chroot jail and I'd be happy to review a PR implementing that.
- Allowing to reset the default packages sounds like a good idea though. Maybe we should add the current defaults to the `extraPackages` config so that users may reset the list with `mkForce`.
