From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Thu, 26 Dec 2024 21:49:56 +0000
Message-ID: <368262.c2563120843@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2563120843
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue with one of my hosts.

Some other hosts were not affected because they are using k3s which has `network-online.target` in `wants` & `after`...

I now wonder why things like `sshd` don't have `wants` set. And then I also wonder what's the reason for starting the network stack not directly with `multi-user.target` when there are lots of units that depend on networking :thinking:
