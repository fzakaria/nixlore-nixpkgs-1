From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 19:27:09 +0000
Message-ID: <388463.c3025252065@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3025252065
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that bin_path permission error was the only thing still on my radar, but I hadn't found the time and motivation for it...

I was thinking of doing something like `bin_path = "/run/dovecot2/";`, but that seems to fail too as that directory itself is owned by root:

```
Error: sieve: binary /run/dovecot2/84lkfddk8d88ib7zh3zh6hmy5lrvn54x-after.svbin: save: failed to create temporary file: open(/run/dovecot2/84lkfddk8d88ib7zh3zh6hmy5lrvn54x-after.svbin.) failed: Permission denied (euid=986(dovemail) egid=985(dovemail) missing +w perm: /run/dovecot2, dir owned by 0:0 mode=0755)
```

we could maybe create a `sieve_scripts` subdir there in preStart and then `bin_path = "/run/dovecot/sieve_scripts/";`?
