From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Mon, 06 May 2024 08:31:28 +0000
Message-ID: <309099.c2095451650@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2095451650
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the k3s docs say that containers continue running when the service is stopped "to allow high availability during upgrades."

For the NixOS scenario, is there some way we can keep the containers running while you're updating to a new version of the k3s service, but also kill everything when the system is transitioning to a `services.k3s.enable=false` state? 

I feel it's important for a declarative system like NixOS that if I enable k3s, and then go back to disabling it, my system shouldn't end up in a different state with lots of extra containerd processes running (and these might even persist after a reboot?).

> won't work as killall also stops the k3s service

FWIW when I was experimenting with purging a k3s cluster from my system, I found that I needed to tweak it. It seems likely that we'd want to check in a slightly modified version of k3s-killall.sh in any case.
