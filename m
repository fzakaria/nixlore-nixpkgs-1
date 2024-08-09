From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen: documentation and build fixes
Date: Fri, 09 Aug 2024 10:20:59 +0000
Message-ID: <331867.c2277631228@nixpkgs.nixlore.dev>
In-Reply-To: <331867@nixpkgs.nixlore.dev>
References: <331867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331867#issuecomment-2277631228
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People who originally built PR #324693 couldn't reproduce this either, and OfBorg compiled it successfully. I have no idea why the problem is in Hydra.

I know there shouldn't be anything different between Hydra and a simple `nix build`, but over the arvo I've tried running my own Hydra instance on my machines, and all builds passed.

The error is 141, a SIGPIPE. The problematic code is in the [Figs Makefile](https://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/figs/Makefile;h=e128a4364fad3b49565769e78f1397cf13a7976d;hb=HEAD):
```makefile
%.png:  %.fig
        $(FIG2DEV) -L png $< >$@.tmp
        mv -f $@.tmp $@
```
When running `fig2dev`, this is the final command:
```bash
fig2dev -L png network-bridge.fig >network-bridge.png.tmp
mv -f network-bridge.png.tmp network-bridge.png
```
If it's relevant, on the following Hydra builders, the build **succeeded**:
- `t4b.cunat.cz`
- `25a0f091.packethost.net`

On this last run, the build only failed on the following builder:
- `531e49c0.packethost.net`
