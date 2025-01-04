From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Sat, 04 Jan 2025 04:40:25 +0000
Message-ID: <366922.c2570048726@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2570048726
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like the symlink in the `bin/` folder is now pointing nowhere and the pkgconfig directory is complete absent.

```
greg@jude ~ @ ll result/bin/
total 4
lrwxrwxrwx 6 root root 14 Dec 31  1969 libz.dll -> libz.dll.1.3.1
greg@jude ~ @ ll result/lib/
total 164
lrwxrwxrwx 6 root root     14 Dec 31  1969 libz.dll.1 -> libz.dll.1.3.1
-r-xr-xr-x 2 root root 162816 Dec 31  1969 libz.dll.1.3.1
```

Might need to adjust that `ln` call
