From: "qlibp" <qlibp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 24 Jun 2025 09:49:49 +0000
Message-ID: <409848.c2999603579@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2999603579
X-GitHub-Login: qlibp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Thanks for your response. Here's some detail settings.

I'm behind my company proxy. But the certificate should be valid. (I tested it with local installed curl). 

Also, I try the following command, and it did work.
```
nix-shell -p curl --run "curl -vI https://github.com/stevearc/conform.nvim.git"
```

---
- OS: ubuntu (try both 18.04 & 20.04)
- user-only nix installation, through Determinate Nix Installer
```
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install linux \
  --extra-conf "sandbox = false" \
  --init none
```

- nixpkgs revision: 4206c4cb56751df534751b058295ea61357bbbaa (I try multiple version already, I remeber that I don't encounter this situation in old version 1925c603f17fc89f4c8f6bf6f631a802ad85d784.)

---
I suspect the error is caused by `nix-prefetch-git` tool. I don't even have problem with nixpkg built-in `fecthFromGithub` function.
