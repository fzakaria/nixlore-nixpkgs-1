From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sun, 26 Jan 2025 13:02:28 +0000
Message-ID: <372135.c2614409970@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2614409970
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further info:

navigating to `/dev/dri/by-path/` and running an `ll` shows me this:

```
lrwxrwxrwx - root 26 Jan 12:32  pci-0000:07:00.0-card -> ../card1
lrwxrwxrwx - root 26 Jan 12:32  pci-0000:07:00.0-platform-simple-framebuffer.0-card -> ../card0
lrwxrwxrwx - root 26 Jan 12:32  pci-0000:07:00.0-render -> ../renderD128
```

seems card0 is simplefb? This is probably linked to these issues?

edit:
arch linux did something like this: https://github.com/archlinux/linux/commit/41174ed31a1dd5a5f5607e3965d2ce5db2af7cb8

could implementing something like this solve the issues?
