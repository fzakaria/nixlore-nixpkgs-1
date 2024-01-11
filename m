From: "barab-i" <barab-i@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Thu, 11 Jan 2024 16:21:19 +0000
Message-ID: <280041.c1887514586@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1887514586
X-GitHub-Login: barab-i
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>~
>❯ swayosd-server
>SwayOSD LibInput Backend isn't available, waiting...
>```

Well, it is not an error message at all; you can ignore it. swayosd-libinput-backend automatically detects caps lock, num lock and scroll lock. I'm not sure how to make it work, but libinput backend wasn't working in the 2023-07-18 version either, and it is not necessary.
``` bash
# Capslock (If you don't want to use the backend)
bindsym --release Caps_Lock exec swayosd-client --caps-lock
```
