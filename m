From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non deterministic build failure: zynaddsubfx
Date: Sun, 03 Nov 2024 22:10:03 +0000
Message-ID: <353482.c2453594834@nixpkgs.nixlore.dev>
In-Reply-To: <353482@nixpkgs.nixlore.dev>
References: <353482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353482#issuecomment-2453594834
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks for reporting this @nipsy! Based on the source of the test, it looks like it sleeps for 3 seconds before testing the port, and if it can't connect, it'll fail: https://github.com/zynaddsubfx/zynaddsubfx/blob/3.0.6/src/Tests/check-ports.rb#L17-L21.

There's a comment describing it in more detail:
```
# NOTE: If you add too much debug output to zyn, it will be blocked when writing into the pipe,
#       leading to MiddleWare to not reply and to port-checker to fail.
#       This script should be rewritten to keep reading (and printing) zyn's messages.
```

So it's not deterministic, but it's unlikely to fail.

It might make sense just to disable the test in the nix build, but it would be better to fix this upstream.
