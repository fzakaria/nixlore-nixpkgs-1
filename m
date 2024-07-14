From: "ahbnr" <ahbnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Sun, 14 Jul 2024 07:53:44 +0000
Message-ID: <298165.c2227231440@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2227231440
X-GitHub-Login: ahbnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, from my tests, the issue is not that container-to-container communication is broken, but rather that the firewall drops _forwarded_ packets. This causes problems with [kind](https://kind.sigs.k8s.io/) (e.g. [kubernetes-sigs/kind#3443](https://github.com/kubernetes-sigs/kind/issues/3443)) and other projects that that expect containers to act as gateways.

The situation described by squat looks quite similar to a problem I recently encountered. So perhaps the following information is useful to someone since it helped me quite a bit:

Instead of completely disabling the firewall, it might be sufficient to disable `networking.firewall.checkReversePath`.
Alternatively, one can add specific exceptions to the chain `nixos-fw-rpfilter` in the `mangle` table, see also https://unix.stackexchange.com/a/780036/625340
