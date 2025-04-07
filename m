From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 10:11:42 +0000
Message-ID: <396506.c2782806297@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#issuecomment-2782806297
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re failing AArch64 tests:

I added the following to the `nixos/tests/cosmic.nix` file:
```
    virtualisation.qemu.options = [
      "-display dbus,gl=on"
    ];
```

And it gave me the following error:
```
qemu-system-aarch64: OpenGL support was not enabled in this build of QEMU
```
