From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 09:12:38 +0000
Message-ID: <371556.c4414919492@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4414919492
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ strace -e trace=readlink,openat,stat   /var/lib/wifiman/wifiman-desktopd 2>&1 | grep -E "proc/self|service\.json|\.env"
openat(AT_FDCWD, "/proc/self/maps", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/var/lib/wifiman/.env", O_RDONLY|O_CLOEXEC) = 7
2026-05-10T11:11:30+02:00 ERROR: Failed to create temp file /var/lib/wifiman/service.json.tmp: open /var/lib/wifiman/service.json.tmp: permission denied
2026-05-10T11:11:30+02:00 ERROR: Failed to save configuration after resetting connections: open /var/lib/wifiman/service.json.tmp: permission denied
```

Yep some wrong there. I'll explore more
