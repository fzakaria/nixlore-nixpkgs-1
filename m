From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 12 Oct 2024 04:30:23 +0000
Message-ID: <347222.c2408376260@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2408376260
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on `aarch64-linux`.
```
zen-browser-unwrapped> 00:00:03 checking whether the target C++ compiler can be used... yes
zen-browser-unwrapped> 00:00:04 checking for unwind.h... yes
zen-browser-unwrapped> 00:00:04 checking for target linker... lld
zen-browser-unwrapped> 00:00:04 checking for _Unwind_Backtrace... yes
zen-browser-unwrapped> 00:00:04 Traceback (most recent call last):
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/configure.py", line 351, in <module>
zen-browser-unwrapped> 00:00:04     sys.exit(main(sys.argv))
zen-browser-unwrapped> 00:00:04              ^^^^^^^^^^^^^^
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/configure.py", line 141, in main
zen-browser-unwrapped> 00:00:04     sandbox.run()
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 522, in run
zen-browser-unwrapped> 00:00:04     self._value_for(option)
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 627, in _value_for
zen-browser-unwrapped> 00:00:04     return self._value_for_option(obj)
zen-browser-unwrapped> 00:00:04            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/python/mozbuild/mozbuild/util.py", line 916, in method_call
zen-browser-unwrapped> 00:00:04     cache[args] = self.func(instance, *args)
zen-browser-unwrapped> 00:00:04                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
zen-browser-unwrapped> 00:00:04   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 694, in _value_for_option
zen-browser-unwrapped> 00:00:04     raise InvalidOptionError(
zen-browser-unwrapped> 00:00:04 mozbuild.configure.options.InvalidOptionError: --enable-eme is not available in this configuration
zen-browser-unwrapped> 00:00:04 W Exception when writing resource usage file: [Errno 2] No such file or directory: '/build/source/engine/obj-aarch64-unknown-linux-gnu/instrume
nted/.mozbuild/profile_build_resources.json'
zen-browser-unwrapped> 00:00:04  Config object not found by mach.
zen-browser-unwrapped> 00:00:04 *** Fix above errors and then restart with "./mach build"
```
[This issue](https://github.com/zen-browser/desktop/issues/385#issuecomment-2336806130) probably contains the solution. We just need to create the mozbuild for aarch64 linux
