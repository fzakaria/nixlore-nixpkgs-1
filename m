From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sun, 30 Mar 2025 22:51:46 +0000
Message-ID: <393113.c2764785577@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2764785577
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got a chance to try as well with 2.6.3, unfortunately still segfaulting with a different user directory:
```shell
╰─❯ mkdir -p /tmp/vcv-home
╰─❯ Rack -u /tmp/vcv-home
libEGL warning: egl: failed to create dri2 screen
libEGL warning: egl: failed to create dri2 screen
Gdk-Message: 18:46:12.568: Error 71 (Protocol error) dispatching to Wayland display.
Gdk-Message: 18:46:12.669: Error 71 (Protocol error) dispatching to Wayland display.
fish: Job 1, 'Rack -u /tmp/vcv-home' terminated by signal SIGSEGV (Address boundary error)
```

I also got the log, which I've attached in this gist: https://gist.github.com/Herschenglime/ff7dd977e6e5a081b36425256328f51e

Seems like it's not detecting the software's version and as a result failing to load the core plugins, although I don't know much about VCV's internals.

Hope this helps!
