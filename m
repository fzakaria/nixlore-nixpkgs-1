From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 02:05:30 +0000
Message-ID: <282795.c1905160730@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#issuecomment-1905160730
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other breakage in that hydra eval:
bees: https://cache.nixos.org/log/zfbx1d4flzkw3qk30mv6hb1wyhhvgk2f-vm-test-run-bees.drv - believed to be at best a race condition, but doesn't touch network, so ???
fcitx: https://cache.nixos.org/log/aakhfl6nr893c5k7882nj2zc5niw7dak-vm-test-run-fcitx5.drv - I have no idea at all honestly. can't much understand why this would be our regression.
firefox: https://cache.nixos.org/log/hflfz6m3nzx7zc33w6mmm4fnwkl8qzhf-vm-test-run-firefox.drv - EMFILE system-wide. how?! Was told by K900 this is an existing issue
floorp: https://cache.nixos.org/log/5h7c9s6b7y80hlbgihsw08ppw75mi2xz-vm-test-run-floorp.drv - maybe same issue as firefox, but seems like a dodgy test design. idk.
hadoop: https://cache.nixos.org/log/vidh0xjw31n05ih0jp9075c2l8v9gq6r-vm-test-run-hadoop-hbase.drv client disconnect? doesn't feel like it was our fault, but idk.
kafka: https://cache.nixos.org/log/l9ifr8d10vsfp4zlvfq26h5r571gvl3i-vm-test-run-kafka_2_8.drv ~~this is actually plausibly our fault, and probably fixed by making it depend on network-online.target somewhere, perhaps in the test, perhaps in the service. leaning toward service because it was started by systemd and failed there.~~ cannot repro 😭 
keycloak: https://cache.nixos.org/log/1rrljqp27nir794i1p728jz9hjwn8vdh-vm-test-run-keycloak.drv 401s?!?! Can't really see this being our fault, but idk.
nixos-rebuild: https://cache.nixos.org/log/q8wpwws6fchnlp6byqdj7v982zpsz2kf-vm-test-run-nixos-rebuild-target-host.drv works on my machine :sob:
opentabletdriver: https://cache.nixos.org/log/v41kqqcbir81pnwgqfc9fmxq0705x409-vm-test-run-opentabletdriver.drv - suspect race condition, may have been exposed by us but not caused by us
starship: https://cache.nixos.org/log/pmjzgn5xyrw4q13l27n2k6il6f7n0lin-vm-test-run-starship.drv - at best it is broken because of network interfaces not being up, but this is a shell prompt?!
warzone2100: https://cache.nixos.org/log/rgkbmrmm6xlf5j75dni5fw6jhh3lyffv-vm-test-run-warzone2100.drv - ????? maybe network dependency?? doubt it? but idk?

The x11 based ones failing might be indicative of needing tighter dependencies, but the rest of these just look like weird flakiness.
