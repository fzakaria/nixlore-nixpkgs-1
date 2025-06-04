From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video-subtitle-extractor: init at 2.2.0
Date: Wed, 04 Jun 2025 23:30:12 +0000
Message-ID: <413855.c2941950966@nixpkgs.nixlore.dev>
In-Reply-To: <413855@nixpkgs.nixlore.dev>
References: <413855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413855#issuecomment-2941950966
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn Thanks for your suggestions, I tried to implement your suggestions as much as possible
I'm editing the package a bit now and trying to make it better.

If I can get in touch with the developer of the package, maintenance will be easier.

Right now we have to solve a lot of problems manually.
I am unlikely to use postPatch, but I will try.

I completely removed the Cuda code lines.
was causing paddlepaddle and paddlepaddle-gpu , file conflict.
I will try to solve this, without this I think using cuda is useless.
Right now it only works with CPU but it's fast enough

If you have some time, could you check again?



There is only one problem I cannot solve. I am not exactly sure what is causing it.
After the program finishes all its tasks, it gives the following error output and closes.


`--------------------------------------
C++ Traceback (most recent call last):
--------------------------------------
No stack trace in paddle, may be caused by external reasons.

----------------------
Error Message Summary:
----------------------
FatalError: `Termination signal` is detected by the operating system.
  [TimeInfo: *** Aborted at 1749075528 (unix time) try "date -d @1749075528" if you are using G
NU date ***]
  [SignalInfo: *** SIGTERM (@0x3e800040889) received by PID 264330 (TID 0x7376df574740) from PI
D 264329 ***]`
