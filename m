From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: should restart on-failure by default
Date: Tue, 26 Dec 2023 22:45:14 +0000
Message-ID: <266837.c1869806887@nixpkgs.nixlore.dev>
In-Reply-To: <266837@nixpkgs.nixlore.dev>
References: <266837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266837#issuecomment-1869806887
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking time to implement the change!

---

> Does frigate in fact crash for you regularly?

Sorry for failing to provide the context in the original report!

In my case it was actually due to an OOM condition. I'm not sure if frigate leaks or what, but I see the amount of memory frigate (or an associated service such as ffmpeg or go2rtc) consumes increase over a fairly long period of time (timescale in weeks.) It just so happened that I had sized the VM frigate runs inside quite tightly and OOM killer would kick in after a month of uptime or so.

That said, regardless of this experience being in part a PEBCAK, frigate is a service that, I suspect, most of users will expect to be running even through crashes.
