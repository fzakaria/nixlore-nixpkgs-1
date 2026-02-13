From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 13 Feb 2026 13:25:03 +0000
Message-ID: <404864.c3897233861@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3897233861
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Summarizing a conversation that happened in NixOS systemd on Matrix](https://matrix.to/#/%21SsuQHVzf59iBgk6YIm%3A0upti.me/%24FYSzc-rTrV40R1Xjn02PoR81Vjmoz0qEi_0Z_7pSkA4?via=nixos.org&via=matrix.org&via=tchncs.de):

systemd upstream will not change their mind as mentioned above. After talking and looking at the options again with those who raised a concern, here are the current conclusions.

@emilazy @dramforever @alyssais accepts the compromise of either of these options:

- `inherit (linuxPackages_latest) ebpf-headers` and feeding these headers to systemd. This induces an extra kernel rebuild for bootstrapping and cross compilation to the latest Linux kernel version in the tree.
- `linuxPackages.systemd` (i.e. a systemd per kernel version) and feeding the headers induced by `linuxPackages.kernel` to that systemd. This induces `#nr of kernel in tree` extra rebuilds of systemd which are known [to take 6 minutes](https://hydra.nixos.org/build/319823096). The output of systemd is not a particularly large one neither.

Important notes:

- systemd will not make BPF a dependency in `libsystemd`, there's no cyclical dependency concern in the future.
- systemd will introduce CO-RE queries once a breakage will occur but will not deal with it until it's proven to be an actual problem. Other projects' problems are not considered valid because systemd does not have the same usage.
- Upgrading systemd at runtime seems still supported for now, but if we move it under `linuxPackages.systemd`, there's a possible miscommunication about it being able to upgrade.

The last solution seems preferred because it save up rebuilds for people who may be doing things with limited resources and pushes the (limited) churn on Hydra [except for the fact that there's 100 consumers of systemd in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22systemd%2C%22+path%3Apkgs&type=code) which may just want libsystemd actually.
