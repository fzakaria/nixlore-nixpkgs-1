From: "willhansen" <willhansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing python dependency for `bashreadline` of `bcc`
Date: Mon, 22 Jul 2024 04:01:29 +0000
Message-ID: <328743.c2241997252@nixpkgs.nixlore.dev>
In-Reply-To: <328743@nixpkgs.nixlore.dev>
References: <328743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328743#issuecomment-2241997252
X-GitHub-Login: willhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also fixing that we need to pass the path to libreadline manually on nixos

@martinetd, could you expand on that?  I'm trying to switch over to bpftrace, and that sounds related to my current issue (which I acknowledge is a bit of a tangent).

```
  ██will@will-pc 🯰🯳 ~  ꧁ ꧂   𐁙   𐙀   ៚ 𑜿  𐃆 𐼽 ꫝꫜ  𐀢꩜  𒓎    ꘐ
██  🯁🯂🯃mysudo bpftrace -e 'uretprobe:'"$(realpath $(which bash))"':readline {time("%H:%M:%S  ");printf("%-6d %s\n", pid, str(retval));}'                                   ⌚ 2024-07-21 20:59:40-07:00   130 ↵
Attaching 1 probe...
ERROR: Could not resolve symbol: /nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:readline, cannot attach probe.
  ██will@will-pc 🯰🯳 ~  ꧁ ꧂   𐁙   𐙀   ៚ 𑜿  𐃆 𐼽 ꫝꫜ  𐀢꩜  𒓎    ꘐ
██  🯁🯂🯃mysudo bpftrace -l 'uretprobe:'"$(realpath $(which bash))"':*readline*'                                                                                             ⌚ 2024-07-21 20:59:41-07:00   255 ↵
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:initialize_readline
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:pcomp_set_readline_variables
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:posix_readline_initialize
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:readline_set_char_offset
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:yy_readline_get
uretprobe:/nix/store/bh6w9sbfz2m5w1bd4cg2ndw1s66agkfd-bash-interactive-5.2p26/bin/bash:yy_readline_unget
```
