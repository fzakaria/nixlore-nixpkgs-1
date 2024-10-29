From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocsinventory-agent: 2.10.1 -> 2.10.4
Date: Tue, 29 Oct 2024 10:11:16 +0000
Message-ID: <351733.r2401383409@nixpkgs.nixlore.dev>
In-Reply-To: <351733@nixpkgs.nixlore.dev>
References: <351733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351733#pullrequestreview-2401383409
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @anthonyroussel,

I haven't used `ocsinventory-agent` in a while and the update itself looks alright.

If I run `nixpkgs-review` on your PR it seems to build fine, but I'm not sure whether the binary is working as intended.
```
[nix-shell:~/.cache/nixpkgs-review/pr-351733]$ sudo ./results/ocsinventory-agent-x86_64-linux/bin/ocsinventory-agent
Duplicate specification "R|remotedir=s" for option "r"
Duplicate specification "p|password=s" for option "p"
[error] Cannot establish communication : 301 Moved Permanently
```
However, might just be a configuration issue. Have you successfully tested the binary?

The `ipdiscover` binary seems to work fine:
```
[nix-shell:~/.cache/nixpkgs-review/pr-351733]$ sudo ./results/ocsinventory-agent-x86_64-linux/bin/ipdiscover <interface>
<IPDISCOVER>
<H><I>x.x.x.x</I><M>xx:xx:ff:fc:6a:12</M><N>_gateway</N></H>
```
