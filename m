From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 16:48:00 +0000
Message-ID: <311971.r2058540356@nixpkgs.nixlore.dev>
In-Reply-To: <311971@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#pullrequestreview-2058540356
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The killall script covers the basic use case but not all use cases (iptables, for instance, may have different cleaning requirements if you use calico vs flannel like this script assumes). I would suggest we make this possible to use, but optional so that someone could inject their own cleanup script if desired.
