From: "asayers" <asayers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-generator: error formatting zram device
Date: Mon, 11 Aug 2025 12:34:42 +0000
Message-ID: <422415.c3174576537@nixpkgs.nixlore.dev>
In-Reply-To: <422415@nixpkgs.nixlore.dev>
References: <422415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422415#issuecomment-3174576537
X-GitHub-Login: asayers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the ext2 formatting issue by adding this (and thanks to @Fuuzetsu for the tip):

```nix
  systemd.services."systemd-zram-setup@".path = with pkgs; [ e2fsprogs ];
```

systemd-zram-setup@zram1.service now succeeds:

```
Aug 11 21:00:06 potato systemd[1]: Starting Create swap on /dev/zram1...
Aug 11 21:00:07 potato systemd-makefs[1189137]: /dev/zram1 successfully formatted as ext2 (label "zram1", uuid 6e94492a-f007-4c1a-b1c6-f07e0bd644fd)
Aug 11 21:00:07 potato systemd[1]: Finished Create swap on /dev/zram1.
```

🎉 

Although now I have a new problem, which is that it fails to mount:

```
Aug 11 21:00:07 potato systemd[1]: Mounting Compressed Storage on /dev/zram1...
Aug 11 21:00:07 potato mount[1189176]: mount: /var/cache/volatile: wrong fs type, bad option, bad superblock on /dev/zram1, missing codepage or helper program, or other error.
```

~...so perhaps `mkfs.ext2` wasn't as successful as it claims.~

I think the reason it fails to mount is that immediately after systemd-zram-setup@zram1 finishes setting up /dev/zram1, the service stops, and `ExecStop` resets the device back to zero bytes.
