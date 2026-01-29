From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Thu, 29 Jan 2026 23:44:56 +0000
Message-ID: <404864.c3820974260@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3820974260
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it is untenable to put a kernel build extremely early (mass rebuild early) in the bootstrap order. Since systemd insists on not providing a modular build (e.g. using Meson subprojects, like Nix does), they are forcing us into this situation. There are only two ways out:

1. @dramforever's https://github.com/systemd/systemd/pull/40482
2. Build the `vmlinux.h`-using BPF-using components (`systemd-networkd`, `systemd-nsresourced`) as separate packages not part of the main `systemd`, but linking the main `systemd` (unlike `systemd`vs `systemdMinimal`, which is a lousy situation)

I would be happy with either solution --- 2 also works because then I don't believe `systemd-networkd` or `systemd-nsresourced` would be depended-upon enough to cause mass rebuilds, so a gratuitous kernel build dep just for those isn't *so* bad.

However, if upstream doesn't like either (they appear to not like 1, and my understanding is that they have always been against 2), then we should definitely go with 1, because it is a patch small enough that we could just land it ourselves downstream, over their objections, whereas 2 will be effectively impossible to maintain downstream.
