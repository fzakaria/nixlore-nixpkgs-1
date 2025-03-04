From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Tue, 04 Mar 2025 12:28:57 +0000
Message-ID: <381075.r2654055205@nixpkgs.nixlore.dev>
In-Reply-To: <381075@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#pullrequestreview-2654055205
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm (with nits)

Tests are passing just fine on x86_64-linux (haven't checked aarch64-linux lately, the tests there kept running into OOM last time I did check, besides I don't have the resources to compile Ceph for that platform \~.\~), at least on this very commit, I have not cherry-picked the commit, and *nixosTests* does not play nice with overlays (#55798).

I had to [tweak some of my local sandboxing](https://git.shell.bsocat.net/infra/commit/?id=0432dd3db6c4cd53dfd6e764c9c1bf38393841e9) (in place to give every daemon its own IP address) for further testing because 19.2.1 has introduced a dependency on `/run/udev/data` for reading device data. I'm not quite sure whether I like that dependency or not, but I'll grant them that it is definitely cleaner than some of the guesswork that was in place before https://github.com/ceph/ceph/commit/38a4870711fe2093cf7a8b82cde64496a1c3b33c, so I probably shouldn't complain either way.
In any case I doubt anyone else is going to run into this issue, therefore not a blocker for a backport IMHO. 

As soon as I had that done everything worked smoothly:

```json
{
    "mon": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 3
    },
    "mgr": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 1
    },
    "osd": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 10
    },
    "mds": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 3
    },
    "rgw": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 2
    },
    "overall": {
        "ceph version 19.2.1 (9efac4a81335940925dd17dbf407bfd6d3860d28) squid (stable)": 19
    }
}
```

For reference:

- code for running on 24.11: https://git.shell.bsocat.net/infra/commit/?id=1573f97e2ff15a2a89b96ffefe3a030152e33834
- hydra build of the node: https://hydra.shell.bsocat.net/build/28434#tabs-buildsteps

---

Enough compiling of boost and Ceph for one day, thanks for the great work as always!

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
