From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Wed, 20 Nov 2024 23:37:35 +0000
Message-ID: <352523.c2489757703@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2489757703
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking `nixosTests.networking.scripted.virtual`:
```
Test "Test interfaces clean up" failed with error: "Some virtual interface has not been properly cleaned:
tun0: tun persist user 0
tap0: tap persist user 0
"
```
However I think the test is not correct: stopping network-addresses-* should not stop make the device disappear from `ip tuntap list`. (guess who wrote the test? https://github.com/NixOS/nixpkgs/pull/34442)
