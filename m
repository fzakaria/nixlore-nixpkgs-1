From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv Rust fixes
Date: Sat, 02 Dec 2023 08:53:23 +0000
Message-ID: <268168.c1837092158@nixpkgs.nixlore.dev>
In-Reply-To: <268168@nixpkgs.nixlore.dev>
References: <268168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268168#issuecomment-1837092158
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke rustc on armv7l-linux and riscv64-linux when evaluating with NixOS system:
```
62f7a6dcc1a2baf50e757a6a0bce1083692e0e56 is the first bad commit
commit 62f7a6dcc1a2baf50e757a6a0bce1083692e0e56
Author: Alyssa Ross <hi@alyssa.is>
Date:   Fri Nov 17 20:16:22 2023 +0100

    lib.systems.elaborate: fix passing `rust`

    Usually, attributes passed explicitly to elaborate take precedence
    over the elaborated ones, but since we also elaborate the nested
    "rust" attrset, we need to push that one level down, so the rest of
    "rust" is still filled in if you just pass
    { rust = { config = ... } }.

    I've had to drop the assertion that checked that at most one of "rust"
    and "rustc" was part of the un-elaborated system, because doing this
    broke passing an elaborated system in, which should be idempotent.

    For the same reason, I've also had to make it possible for
    rust.rustcTargetSpec to be passed in.  Otherwise, on the second call,
    since platform was filled in by the first, the custom target file
    would be constructed.  The only other way to avoid this would be to
    compare the platform attrs to all built in Rust targets to check it
    wasn't one of those, and that isn't feasible.

    Fixes: e3e57b8f1885 ("lib.systems: elaborate Rust metadata")

 lib/systems/default.nix | 184 ++++++++++++++++++++++++------------------------
 1 file changed, 92 insertions(+), 92 deletions(-)
```
Used commands:
```console
git bisect start
git bisect good 19cbff5
git bisect bad e92039b55bcd
git bisect run nix-build nixos -A pkgs.rustc --argstr system riscv64-linux -I nixos-config=test.nix --dry-run
```
`test.nix` looks like this:
```nix
{
  boot.loader.grub.device = "/dev/sda";
  fileSystems."/".device = "/dev/sda1";
  services.sshd.enable = true;
}
```
See https://github.com/NixOS/nixpkgs/issues/271000 for more info
