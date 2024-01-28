From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 14:00:59 +0000
Message-ID: <281819.c1913606788@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913606788
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! If I set systemd-resolved = true; (and I had to reboot), then it does resolve .local addresses, but it resolves them to 127.0.0.1 (which is not correct)!

```
❯ echo $HOST
coffeeguy
❯ ping ibis.local
PING ibis.local (127.0.0.1) 56(84) bytes of data.
64 bytes from localhost (127.0.0.1): icmp_seq=1 ttl=64 time=0.082 ms
64 bytes from localhost (127.0.0.1): icmp_seq=2 ttl=64 time=0.123 ms
64 bytes from localhost (127.0.0.1): icmp_seq=3 ttl=64 time=0.095 ms
64 bytes from localhost (127.0.0.1): icmp_seq=4 ttl=64 time=0.121 ms
```

Maybe we can just wait on this issue for other people to weigh in. Maybe I am the only one with this strange issue, although I don't think I did anything weird in my config.
