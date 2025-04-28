From: "vtechev" <vtechev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coolercontrol: Missing gtk dependency
Date: Mon, 28 Apr 2025 19:30:19 +0000
Message-ID: <400268.c2836295827@nixpkgs.nixlore.dev>
In-Reply-To: <400268@nixpkgs.nixlore.dev>
References: <400268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400268#issuecomment-2836295827
X-GitHub-Login: vtechev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 thanks for looking into it, and sorry for the delay.

I tried `env WAYLAND_DISPLAY= coolercontrol` and got some new messages in addition to the others:
```
** (WebKitWebProcess:3455231): WARNING **: 17:08:35.477: Can't connect to a11y bus: Could not connect: Permission denied
Failed to create GBM buffer of size 1600x900: Invalid argument
```
The first made me think `coolercontrol` might be happier with `root`, so I gave it a go with `sudo env WAYLAND_DISPLAY= coolercontrol` and the only message I got was the last one: `Failed to create GBM buffer of size 1600x900: Invalid argument`. But this time the window stayed open! It just didn't have any widgets in it.

![Image](https://github.com/user-attachments/assets/9b5a7870-9055-4487-b886-5315edf4df3f)
