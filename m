From: "qlibp" <qlibp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Mon, 07 Jul 2025 13:47:47 +0000
Message-ID: <409848.c3045264780@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3045264780
X-GitHub-Login: qlibp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Yep, you're correct, all commands work.
- I'm actually finding this error when using nixvim, and I still get the following error when building nixvim. But I don't think it's error caused by nixvim.
```
exporting https://github.com/stevearc/overseer.nvim.git (rev 72c68aab0358c92f451168b704c411c4a3e3410e) into /nix/store/yi3yyky145s0mixn1wkmx3xmfbd81dcn-source
Initialized empty Git repository in /nix/store/yi3yyky145s0mixn1wkmx3xmfbd81dcn-source/.git/
fatal: unable to access 'https://github.com/stevearc/overseer.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
fatal: unable to access 'https://github.com/stevearc/overseer.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
fatal: unable to access 'https://github.com/stevearc/overseer.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
Unable to checkout 72c68aab0358c92f451168b704c411c4a3e3410e from https://github.com/stevearc/overseer.nvim.git.
```

- Previously, I don't use this cmd: `nix-shell -p git` and directly calling `nix-prefetch-git` which trigger the error I post above. I think nix-shell inherit my terminal's env var, which makes nix-prefetch-git works inside nix-shell?
- And I just make a nix store gc today, I don't know if that would make a key difference.
- After the gc, I can't call nix-prefetch-git directly in terminal, it tells me that I don't have a git command. If I use system's git, it looks like there's some version incompatibility.
```
./.nix-prefetch-git-wrapped --url https://github.com/stevearc/conform.nvim.git
error: unknown option `initial-branch=master'
```
- The system's git incompatibiliby problem may come from the version difference of `nix-prefetch-git`, as you can see, previous version is `/nix/store/ymdd6n9m3lxybvhxx7d1axdrpp4njy1x-nix-prefetch-git`, and today's version is `/nix/store/bwk31sg86wnc5fyzq7aijzj141idbl1g-nix-prefetch-git/bin/nix-prefetch-git`.

Btw, thanks for you patience! It's good to find someone helping me on nix stuff. NIX IS TOO DIFFICULT.
