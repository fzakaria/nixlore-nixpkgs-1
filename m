From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 28 Oct 2024 07:19:41 +0000
Message-ID: <351647.c2440733257@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2440733257
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your detailed testing @damiankorcz!

I'm happy most of the features work for you.

> 1. Can't seem to move the XP Pen app window around. If i use `Meta + Left Click drag` I can move the window around.

Sad that the app disables default window decorations for their custom design. On a window manager like dwm there are no default decorations and I'm used to using keyboard shortcuts to move a window. However on the first "plug in your tablet" screen I can move the window without the keyboard, by starting to drag it on the top (eg. next to the close button). I think that should work on Plasma, can you check that? Otherwise I'm pretty sure it's an upstream bug.

> 2. Importing config doesn't seem to work correctly. I only get this in terminal when selecting the file:
> ```bash
> "/var/lib/pentablet/conf/xppen/config.xml"
> "PenTableLists"
> "1.5"
> "PenTableLists"
> "1.5"
> ```
> Here is the exported settings that I created with the app then tried to reimport after setting everything back to default: [PenTablet_Config_2024-10-27.pcfg.pcfg.zip](https://github.com/user-attachments/files/17535198/PenTablet_Config_2024-10-27.pcfg.pcfg.zip)

I'll try to do some research on the data you sent, but I think an strace output would also help. To minimize the output of strace, please attach it right before you click on the export/import button, and detach it with Ctrl+C after you observe the issue.
```bash
sudo strace -p $(pidof PenTablet | cut -f2) -ff 2> xppen-strace
```

I'll help with addressing the other issues later, I'm just short on time.
