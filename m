From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo-rs: sudo must be owned by uid 0 and have the setuid bit set
Date: Thu, 11 Jan 2024 13:44:31 +0000
Message-ID: <280281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280281
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi! I’m trying to switch to new sudo-rs, but unfortunately have this error:
`sudo-rs: sudo must be owned by uid 0 and have the setuid bit set`

### Steps To Reproduce
```
  security.sudo-rs = {
    enable = true;
    execWheelOnly = false;
  };
```

### Additional context
```
which sudo
/run/wrappers/bin/sudo

ll /run/wrappers/bin/sudo                                                                                                                                                                      
-r-s--x--x 1 root root 63432 Dec 31 13:16 /run/wrappers/bin/sudo

echo $PATH
/run/wrappers/bin:/home/alsvartr/.nix-profile/bin:/nix/profile/bin:/home/alsvartr/.local/state/nix/profile/bin:/etc/profiles/per-user/alsvartr/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```


@nbraud @kirillrdy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280281
