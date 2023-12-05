From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 10:39:15 +0000
Message-ID: <266635.c1840484959@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1840484959
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, these two binaries seem to not find a link target:
> 
> ```shell
> $ fd --no-ignore --hidden -L . results/    --type x -x bash -c 'ldd {} | grep "not found" -q && echo {}' 2>/dev/null
> results/libdnf.py/lib/python3.11/site-packages/hawkey/test/_hawkey_test.so
> results/python310Packages.libdnf/lib/python3.10/site-packages/hawkey/test/_hawkey_test.so
> ```
> 
> Are they even needed?

Thanks, good catch. I really appreciate all your smart fd commands. :)
I've added a line to remove the dir.
