From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: only generate shell completions if possible
Date: Fri, 19 Jul 2024 11:56:36 +0000
Message-ID: <328029.c2238984065@nixpkgs.nixlore.dev>
In-Reply-To: <328029@nixpkgs.nixlore.dev>
References: <328029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328029#issuecomment-2238984065
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work with `emulator` like in the code you posted in https://github.com/NixOS/nixpkgs/issues/327515#issuecomment-2229814199, if you tell it to run the unwrapped binary instead. Not ideal, but prolly okay with a comment to explain it.

---

With `makeWrapper`, `tailscale` is a shell script which `qemu-user` can't handle. You would need to explicitly run a `bash` for `hostPlatform`, or use `makeBinaryWrapper` instead.

The next problem then, is that `qemu-user` doesn't wrap `exec*` syscalls at all:

```
execve("/nix/store/icbwxkkwjgjd8i6a998iqg7agk5sajk7-tailscale-aarch64-unknown-linux-gnu-1.70.0/bin/.tailscaled-wrapped", ["/nix/store/icbwxkkwjgjd8i6a998iq"..., "completion", "bash"], 0x5631c02b4c20 /* 141 vars */) = -1 ENOEXEC (Exec format error)
```

There was a submission for handling this via a command-line argument upstream, but it wasn't accepted: https://lists.gnu.org/archive/html/qemu-devel/2016-01/msg03019.html

The expectation seems to be that we should be using binfmt instead. :confused:
