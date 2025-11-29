From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Add hairpin functionality for dmz host
Date: Sat, 29 Nov 2025 20:30:59 +0000
Message-ID: <315974.c3591920622@nixpkgs.nixlore.dev>
In-Reply-To: <315974@nixpkgs.nixlore.dev>
References: <315974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315974#issuecomment-3591920622
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into extending the nat nixos test to also test the DMZ forwarding, including the reflection/hairpinning I added here. Compared to `networking.nat.forwardPorts.*.loopbackIPs` my approach doesn't require IP addresses and only matches on interfaces and when it would be consumed locally. This makes it potentially more portable for people with dynamic IP addresses. On the other hand, it cannot discern when multiple external IPs are available and only one of the IPs should be NATed. For this, `networking.nat.externalIP` and `networking.nat.externalIPv6` might be reused?

Anyways, I don't use the DMZ feature anymore as well. Let's see how far I get with the tests.
