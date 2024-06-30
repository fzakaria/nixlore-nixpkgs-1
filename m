From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.33.2 -> 1.35.3; fix RUNPATH and formatting
Date: Sun, 30 Jun 2024 02:43:10 +0000
Message-ID: <323501.c2198411733@nixpkgs.nixlore.dev>
In-Reply-To: <323501@nixpkgs.nixlore.dev>
References: <323501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323501#issuecomment-2198411733
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted #323510 to deal with the `glfw` issue but that PR is not enough to fix #309532.

On my system, after applying #323510, `imhex` now crashes in this line of code:

https://github.com/WerWolv/ImHex/blob/dffb7e95e377a31633ca58dc4625a140c201a7df/main/gui/source/init/splash_window.cpp#L524

So it seems that `imhex` is not able to call that opengl function for some reason.

However, with the fix in this PR, `imhex` doesn't crash anymore when calling OpenGL functions. However, I can only see the splash screen and then a transparent window, so `imhex` is still not working properly. I also see some error messages in the console.

```
(...)
[INFO]  [main | Init Tasks]         Loading plugin 'ui.hexpluglib'
[ERROR] [libimhex | Init Tasks]     Loading library 'ui.hexpluglib' failed: fonts.hexpluglib: cannot open shared object file: No such file or directory!
[INFO]  [main | Init Tasks]         Loading plugin 'fonts.hexpluglib'
[INFO]  [main | Init Tasks]         Loading plugin 'builtin.hexplug'
[ERROR] [libimhex | Init Tasks]     Loading library 'builtin.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
(...)
```

In any case, my suggestion is to reopen this PR, if possible, because it's still an improvement.

Thanks!
