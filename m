From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rt_latest
Date: Mon, 28 Oct 2024 14:58:33 +0000
Message-ID: <351387.c2441832453@nixpkgs.nixlore.dev>
In-Reply-To: <351387@nixpkgs.nixlore.dev>
References: <351387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351387#issuecomment-2441832453
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just run into a similar error. `nix flake update` solved it for me

```
error: builder for '/nix/store/layp6k3yx5alf2zaw0vg3zhx5lxxwr7v-linux-config-6.6.53.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/25k6zgnmjzgfblfyl9w96400kbvdk3pn-linux-6.6.53.tar.xz
       > source root is linux-6.6.53
       > setting SOURCE_DATE_EPOCH to timestamp 1727706315 of file linux-6.6.53/virt/lib/irqbypass.c
       > Running phase: patchPhase
       > applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
       > patching file net/bridge/br_private.h
       > Hunk #1 succeeded at 51 with fuzz 2 (offset 12 lines).
       > applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
       > patching file security/keys/request_key.c
       > Hunk #1 succeeded at 117 (offset 3 lines).
       > applying patch /nix/store/9kcpsj3kbx249nd7bz8lg0kyqv0y4h9c-?id=306ed1728e8438caed30332e1ab46b28c25fe3d8
       > patching file net/netfilter/xt_NFLOG.c
       > Hunk #1 FAILED at 79.
       > 1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_NFLOG.c.rej
       > patching file net/netfilter/xt_TRACE.c
       > Hunk #1 FAILED at 49.
       > 1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_TRACE.c.rej
       > patching file net/netfilter/xt_mark.c
       > Hunk #1 FAILED at 62.
       > 1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_mark.c.rej
       For full logs, run 'nix log /nix/store/layp6k3yx5alf2zaw0vg3zhx5lxxwr7v-linux-config-6.6.53.drv'.
```
