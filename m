From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Tue, 29 Oct 2024 08:13:11 +0000
Message-ID: <281331.c2443524731@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#issuecomment-2443524731
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Radvendii, i am rejoining this thread very late. Just tried it out on my machine and got an error where i am not sure if i did anything wrong or if it is a bug.

What i did so far was the following:

1. run `nix-build . -A pkgs.nixosTests.bittorrent.driverInteractive` (in the nixpkgs repo of course)
2. run `./result/bin/nixos-test-driver --rebuild-cmd "nix-build . -A pkgs.nixosTests.bittorrent.driverInteractive"`
3. after `start_all()` and waiting a bit, i changed the configuration of one machine (`client1` in that case) by adding some new package to its `environment.systemPackages`.
4. Run `rebuild()`.
5. This leads to an error `/nix/store/[...]-nixos-vm/system/bin/switch-to-configuration: No such file or directory`

The store path exists, but there's no `bin` in the `system` folder. Not sure what the assumptions were that come with the new code.

Can you give me a pointer what i might have done wrong here?
