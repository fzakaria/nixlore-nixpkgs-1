From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 08:35:55 +0000
Message-ID: <305999.r2019110511@nixpkgs.nixlore.dev>
In-Reply-To: <305999@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#pullrequestreview-2019110511
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very cool that you're interested in dm-verity protected NixOS. That's something I've been working on for while as well!

My biggest issue with this PR is that it's all very entangled with the root kernel command line parameter while it doesn't have to be and probably shouldn't be.

Instead of adding another variant to the root enum, I believe we should add a separate module that you can enable. See https://github.com/nikstur/nix-store-veritysetup-generator/blob/main/nix/modules/verity.nix

If you really want a dm-verity protected root, you can then:

- enable this module
- set the `roothash=` kernel commandline 
- and set `fileSystems."/"` to use `/dev/mapper/root` and whichever fs options (e.g. `ro`) you need.

That's all that should be needed and still allows to use dm-verity differently, e.g. to protect  `/usr` or `/nix/store` with [nix-store-veritysetup-generator](https://github.com/nikstur/nix-store-veritysetup-generator/tree/main)

IMO the test shows (by it's sheer complexity), how ill-suited a verity protected root fs is for NixOS. We'd get the same (or better) security properties if we just protect the Nix store and use some form of impermanence for the root. The simplest form of impermanence would be a tmpfs.  What I've already tested and which works remarkable well is to mount the Nix store under `/usr/nix/store` and then bind mount it to `/nix/store`. Then you can just use the systemd veritysetup-generator.
