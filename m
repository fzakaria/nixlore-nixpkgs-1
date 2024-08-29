From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust build support doesn't use `NIX_LDFLAGS` in link flags
Date: Thu, 29 Aug 2024 19:01:21 +0000
Message-ID: <326944.c2318648442@nixpkgs.nixlore.dev>
In-Reply-To: <326944@nixpkgs.nixlore.dev>
References: <326944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326944#issuecomment-2318648442
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a regression, it just looks like it was something that wasn't considered when the rust builder was created.

It seems like all other packages that use the same workaround I used for ukmm were merged before https://github.com/rust-lang/rust/pull/124129:
- [`asusctl`](https://github.com/NixOS/nixpkgs/commit/4c976baa028c1e3b6bea17c398cd76f807a4a990#diff-111b3f9fb395f3b1f8e350b2e8aac48a508b7e35a842d8760f02d860e7ace866R76-R83)
- [`cosmic-applets`](https://github.com/NixOS/nixpkgs/commit/4309990c6fffe6c810d6aba0b12ecb350970f0c4#diff-3af8f13ff2c5c37b8fb9ee0c792081d0f08b5d0dfda0af6c454ed50a78f79132R47-R53)
- [`cosmic-comp`](https://github.com/NixOS/nixpkgs/commit/b3b7a4ee505a5c67a04d96408c1c9101cc3d634b#diff-e23bb192588b46aae680473921356df5d2730642f52573f7bbf9c87f16c3d39aR35-R43)
- [`cosmic-edit`](https://github.com/NixOS/nixpkgs/commit/209b3dd0d8cfe87ccf14d1b4f71ccb5540f4d887#diff-344b4eb851b791a6e1462913d360854ec7069731cdc2d7489efe250cae62d9e4R82-R91)
- [`cosmic-panel`](https://github.com/NixOS/nixpkgs/commit/038c9e5bafb8c75e218fcf18cf974482a3ab6ba1#diff-ab760698835e12a6d66563ad2caeca0834db8a9a1385f012c9e281ee51dcc25eR39-R45)
- [`cosmic-store`](https://github.com/NixOS/nixpkgs/commit/fcd8d511fbf63926f924cf8a89f2ddfdd4470146#diff-7f8cb4f0596b3ba70ce56df6451b6bd3822876cbd75a4c5f191ab34d74709ddcR65-R73)
- [`cosmic-term`](https://github.com/NixOS/nixpkgs/commit/4d2152d75f59ef1f10f112b0ee6528d3732929d6#diff-7f3c8a7ff13ddeb77e80b6673ffe127118579849688c1f82d446c530f4e5ae71R75-R82)
- [`cosmic-workspaces-epoch`](https://github.com/NixOS/nixpkgs/commit/ee2d9390c3494a01041adb401fb583ef25d5755e#diff-1196f526a4d896ad26b57abd631849d5a3df1161a2794d600f9787862358ca31R43-R51)
- [`xdg-desktop-portal-cosmic`](https://github.com/NixOS/nixpkgs/commit/f6b3cb4a266046c1ad9445a569c1546806cec706#diff-9660ff47e93fc683d7c4a1649e5c181dffa75f2a519f4ae242a2d0c9730cec16R38-R46)
