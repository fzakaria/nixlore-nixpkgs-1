From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary-ninja: init at 4.2.6455
Date: Mon, 09 Dec 2024 13:02:34 +0000
Message-ID: <360314.c2527867939@nixpkgs.nixlore.dev>
In-Reply-To: <360314@nixpkgs.nixlore.dev>
References: <360314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360314#issuecomment-2527867939
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work under wayland:

```
$ binaryninja -platform wayland
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb, eglfs, minimal, offscreen, linuxfb, minimalegl, vnc, vkkhrdisplay.

fish: Job 1, 'binaryninja -platform wayland' terminated by signal SIGABRT (Abort)
```

By the way, there has been another PR to add the free version of binary ninja: https://github.com/NixOS/nixpkgs/pull/322496 (wayland works in this one), which uses autoPatchelfHook.

Also, shouldn't this be named `binaryninja` instead of `binary-ninja` since this is how the executable file here is named and how Vector 35 usually writes it (e.g., https://github.com/Vector35/binaryninja-api etc)? (Personally I would've preferred `binaryninja-free` for clarity, as it is done on AUR.)
