From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpspy: init at 0.6.0
Date: Tue, 09 Jul 2024 05:49:43 +0000
Message-ID: <270861.c2216630567@nixpkgs.nixlore.dev>
In-Reply-To: <270861@nixpkgs.nixlore.dev>
References: <270861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270861#issuecomment-2216630567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try this?

For me, it fails:

```ShellSession
$ nix shell nixpkgs#phpPackages.phpspy -c sudo phpspy --pgrep '-u reader php-fpm' > traces
sh: line 1: objdump: command not found
sh: line 1: objdump: command not found
popen_read_line: No stdout; cmd=objdump -p '/proc/121581/root//nix/store/9yjzhqzdbnf55p1z93gp3jkhriy67ljz-php-8.2.20/bin/php-fpm' | awk '/LOAD/{print $5; exit}'
get_php_base_addr: Failed to get virt_addr
popen_read_line: No stdout; cmd=objdump -p '/proc/121468/root//nix/store/9yjzhqzdbnf55p1z93gp3jkhriy67ljz-php-8.2.20/bin/php-fpm' | awk '/LOAD/{print $5; exit}'
get_php_base_addr: Failed to get virt_addr
```

It looks like it needs `bintools`.
