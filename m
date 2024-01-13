From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Sat, 13 Jan 2024 13:40:34 +0000
Message-ID: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I wanted to create a `yuzu-room` for my friends and I, so I created a `yuzu` module, and then I thought why not make it a real thing and upstream it.

There are still some small things that I want to add and polish, but the main code is there.

What do you think?

Some info:
- the name of the service is `yuzu-multiplayer` but maybe it should be `yuzu` or `yuzu-room`, I really don't know
- the name of the module is `yuzu`, but same question as before.
- All settings options can be overridden by values in a secretsFile (sops-nix/agenix), so you can hide the password and token, but also the room_name or port if you wish.
- values in the secretsFile overrides values from the nix options, would you prefer the other way around?
- The option descriptions comes from the `yuzu-room --help` itself
- I stole the sandboxing options from the `factorio` service, I'll probably add a few things
- i put the module in the `game` directory, should I move it elsewhere?
- And finally, I tested this on `x86_64-linux` and mostly on `aarch64-linux`, which is why I also added `aarch64-linux` to the platforms of the `yuzu` package.


@kira64xyz  @IvarWithoutBones @JoshuaFern @sbruder @K900

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280731
base-commit: 488da42dca7f2e5f8d5dde140430fbf79fe06ff9
