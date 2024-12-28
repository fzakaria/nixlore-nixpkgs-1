From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Sat, 28 Dec 2024 04:08:46 +0000
Message-ID: <368262.c2564164794@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2564164794
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't one of the main problems that (most) services don't have `wants` set and mostly use `after` which only refers to startup/shutdown order and _not_ dependencies.
> 
> And if there is nothing that `wants` NetworkManager (or `network.target` in your above example) then it also won't ever be started...

Even if you have no services that depend on the network target, that doesn't mean you don't want the network target reached. A laptop or workstation might have zero networking services available, but you don't want that fact to prevent users from logging into the console.

For me, Network Manager is something that should be started regardless of any other services. If I have `networkmanager.enable` set to `true`, I *always* want Network Manager to start, even if there are zero configured services dependent on it. I don't want other services waiting for it (unless they're dependent on networking).
