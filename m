From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Fri, 27 Dec 2024 20:05:23 +0000
Message-ID: <368262.c2563997829@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2563997829
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This ensures that NetworkManager doesn't start until after network-pre.target is done, doesn't block logins dependent on multi-user.target, and still allow services like sshd to rely on network.target.

Isn't one of the main problems that (most) services don't have `wants` set and mostly use `after` which only refers to startup/shutdown order and *not* dependencies.

And if there is nothing that `wants` NetworkManager (or `network.target` in your above example) then it also won't ever be started...

---

I'm also wondering why the change in https://github.com/NixOS/nixpkgs/pull/365809 was only done for NetworkManager.
dhcpcd for example is still `wantedBy` `multi-user.target`.
