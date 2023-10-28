From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.27.1 -> 1.27.7 [ backport 23.05 ]
Date: Sat, 28 Oct 2023 23:28:53 +0000
Message-ID: <263966.c1783942021@nixpkgs.nixlore.dev>
In-Reply-To: <263966@nixpkgs.nixlore.dev>
References: <263966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263966#issuecomment-1783942021
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went and looked at Digital Ocean, Vultr, and Scaleway, they all track one point release back on the last three minor versions (AWS does 5, but they don't display the patch version) - so 1.28.2, 1.27.6, and 1.26.9.  [Typhoon Kubernetes](https://github.com/poseidon/typhoon/releases) also seems to bump to one point release behind latest a few days after the latest upstream point release.  They all default to 1.28.

This seems like a good practice to me.  I think at a minimum Nix stable should track one point release behind latest.  Unstable should be the current release.

And maybe ideally, the package should be broken up into the last 3 minor releases kubernetes_1_26, kubernetes_1_27, and kubernetes_1_28.
