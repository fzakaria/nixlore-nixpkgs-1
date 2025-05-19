From: "andrioli" <andrioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Mon, 19 May 2025 13:49:59 +0000
Message-ID: <402359.c2891110641@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-2891110641
X-GitHub-Login: andrioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I execute the rebuild-switch the error is fixed, but If I do another reboot the error come back!

Maybe because I didn't update my nixpkgs to use your branch, I just added the following to my configuration

```
    systemd.tmpfiles.rules = [
      "a+ /var/lib/zerotier-one - - - - mask::x,u:zeronsd:x"
      "a+ /var/lib/zerotier-one/authtoken.secret - - - - mask::r,u:zeronsd:r"
    ];
```

here is my generated tmpfiles.d conf:

```
cat /etc/tmpfiles.d/00-nixos.conf
# This file is created automatically and should not be modified.
# Please change the option ‘systemd.tmpfiles.rules’ instead.

a+ /var/lib/zerotier-one - - - - mask::x,u:zeronsd:x
a+ /var/lib/zerotier-one/authtoken.secret - - - - mask::r,u:zeronsd:r
d /run/keys 0750 root 96
z /run/keys 0750 root 96
d  /run/lock                          0755 root root - -
d  /var/db                            0755 root root - -
L  /var/lock                          -    -    -    - ../run/lock
d  /nix/var                           0755 root root - -
L+ /nix/var/nix/gcroots/booted-system 0755 root root - /run/booted-system
R! /etc/group.lock                    -    -    -    - -
R! /etc/passwd.lock                   -    -    -    - -
R! /etc/shadow.lock                   -    -    -    - -
R! /nix/var/nix/gcroots/tmp           -    -    -    - -
R! /nix/var/nix/temproots             -    -    -    - -
d /run/binfmt 0755 -
D /var/empty 0555 root root -
h /var/empty - - - - +i
d /nix/var/nix/gcroots -
L+ /nix/var/nix/gcroots/current-system - - - - /run/current-system
a+ /var/lib/zerotier-one - - - - u:zeronsd:x
a+ /var/lib/zerotier-one/authtoken.secret - - - - mask::r,u:zeronsd:r
f /root/.nix-channels - - - - https://nixos.org/channels/nixos-24.11 nixos\n
d /lib64 0755 root root - -
L+ /lib64/ld-linux-x86-64.so.2 - - - - /nix/store/smnvrp5zfc975anzbqk9bvmazf3vl21h-stub-ld-x86_64-unknown-linux-musl
d /lib 0755 root root - -
L+ /lib/ld-linux.so.2 - - - - /nix/store/kcj574nnyf3xx1s35kl1an6hgarckg5j-stub-ld-i686-unknown-linux-musl
```

anyway, IDK what is happening 😄
