From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Fri, 03 Jul 2026 17:29:25 +0000
Message-ID: <384302.c4878334318@nixpkgs.nixlore.dev>
In-Reply-To: <384302@nixpkgs.nixlore.dev>
References: <384302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384302#issuecomment-4878334318
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should disable `--enable-jit-sealloc` and just handle it in the systemd units, yes. Upstream explicitly says that you shouldn’t use it and that it’s a bad hacky workaround that doesn’t actually avoid the relevant security risk. I had a WIP commit to do this but it fell through the cracks (so also don’t have the relevant links talking about this to hand).

If anything the choice should probably be “units that benefit from the JIT and accept the security impact” and “units that forgo the JIT for security”.
