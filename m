From: "csarn" <csarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Mon, 12 Aug 2024 20:24:53 +0000
Message-ID: <267101.c2284844496@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-2284844496
X-GitHub-Login: csarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same bug. `strace` shows that `localectl` wants to read `/usr/lib/locales/locales-archive`, so I gave that to it:
```nix
  systemd.tmpfiles.rules = [
    "L /usr/lib/locale/locale-archive - - - - /run/current-system/sw/lib/locale/locale-archive"
  ];
```
Now the output is correct:
```bash
$ localectl list-locales 
de_DE.UTF-8
en_US.UTF-8
```
And after the next login, I can successfully change the language settings in plasma desktop.
