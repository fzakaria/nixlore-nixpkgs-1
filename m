From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Wed, 04 Jun 2025 11:23:52 +0000
Message-ID: <349624.c2939650231@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#issuecomment-2939650231
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks harmless to me and I'd expect the hangs to be because of something else.
@JohnRTitor did it work before this commit?

I'm not too knowledgeable about the image logic.
@RaitoBezarius may know more, but I'd like to be able to rely on tests instead.
I think if you could add a test case for this, it'd be a positive trade-off to go ahead with it (assuming the kernel panic issue is resolved).
We have test cases for `nixos-test-driver` in `all-tests.nix`, but not for the `qemu-vm.nix` module specifically, which is technically its own thing, as it's also used by `nixos-rebuild build-vm`.
It's ok to put it in the `nixos-test-driver` attrset, with a comment `# Tests the qemu-vm.nix module and should be tied to that instead.`
