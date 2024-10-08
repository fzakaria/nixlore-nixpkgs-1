From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] srcOnly: Some improvements
Date: Tue, 08 Oct 2024 15:14:54 +0000
Message-ID: <345198.c2400136873@nixpkgs.nixlore.dev>
In-Reply-To: <345198@nixpkgs.nixlore.dev>
References: <345198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345198#issuecomment-2400136873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 0b77f4ad4f3e5b3ed90cd95fc62d88c95910b414 `srcOnly: some readability improvements` broke my `nixos` system build as:

```
error: builder for '/nix/store/i5yqj8ii5rv166ns67iz0xbdn4frz7gm-glibc-2.40-36-source-unsecvars.drv' failed to produce output path for output 'bin' at '/nix/store/i5yqj8ii5rv166ns67iz0xbdn4frz7gm-glibc-2.40-36-source-unsecvars.drv.chroot/root/nix/store/irxl72hizfw8zz3wqyyj961ggrq6ivai-glibc-2.40-36-source-unsecvars-bin'
error: 1 dependencies of derivation '/nix/store/r5mk1mld0k6yghk3b0l4hs13halz3bqi-security-wrapper-chsh-x86_64-unknown-linux-musl.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2pnq4zhv3hyns5agni7ycdva7fz3cmpp-unit-script-suid-sgid-wrappers-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g9g3z2jgd7xddjyixsxg87c566wld86z-unit-suid-sgid-wrappers.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vqs9wb7vfn5d2rqj5grcaxqjf681aq6p-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/irfa0dpz26al8dmckq2x8q58x4kqy6in-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mc5m0qhs0iip9i63vy7q1lbwrh58pb8q-nixos-system-nixos-24.11.20240929.0b77f4a.drv' failed to build
```

Looks like `outputs = [ "out" ];` was just lost. Probably because `bin` output is now still declared and expects some output.
