From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 10 Sep 2025 13:01:28 +0000
Message-ID: <419274.c3274885634@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3274885634
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same issue (apparently) and I found the following in my logs:

```
Aug 12 14:58:29 home systemd[1]: paperless-consumer.service: Failed to add control inotify watch descriptor for control group /system.slice/system-paperless.slice/paperless-consumer.service: No space left on device
Aug 12 14:58:29 home systemd[1]: paperless-consumer.service: Failed to add memory inotify watch descriptor for control group /system.slice/system-paperless.slice/paperless-consumer.service: No space left on device
```

The drives in the machine are not full at all, memory is not maxed out, the slice is not peaked:

```
     Memory: 986M (peak: 4G, swap: 212.4M, swap peak: 1G)
```

so I _assume_ that it is some inotify limit that comes into play here? Does someone else see inotify stuff in their logs?
