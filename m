From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sun, 08 Dec 2024 11:53:44 +0000
Message-ID: <352629.c2525680496@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525680496
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, we certainly have the libc information in the platforms, so these checks could definitely use that.

My issue is that one libc can be configured in many different ways. Just because you know that you have "picolibc" or "newlib" you don't know exactly what it supports.

For example, in picolibc you can configure at compile time whether you want locale support: https://github.com/picolibc/picolibc/blob/e3a4f137d85c5e902ef0efb7917790518764596e/doc/build.md#internationalization-options

If you turn this off, you also have to set `-DLIBCXX_ENABLE_LOCALIZATION=OFF` for libcxx (`hasLocalization = false` in this PR), otherwise libcxx won't compile. (Though I also could not compile libcxx with localization when I did enable support in picolibc, so there is probably something else missing too.)

Note that in embedded contexts "aggressively disable support for anything you aren't using" is probably a more common behavior due to the much stricter code size limits. (Whereas on desktops you probably don't care about an extra few MB of code size and usually just enable everything someone might need.)

Another example is clocks. (`hasMonotonicClock` in this PR). libcxx expects `clock_gettime` to exists (it checks whether the `_POSIX_TIMERS` macro is defined). Otherwise, it errors out at compile time: https://github.com/llvm/llvm-project/blob/eeadd0128df848eb858ae718984a13fa2c923775/libcxx/src/chrono.cpp#L229

Now picolibc does not provide `clock_gettime` (and can't, because the implementation would be different on every platform) , but if you wanted to provide it (e.g. your MCU has an RTC that's easily accessible through some MMIO registers) I think the best way would be to patch picolibc to provide `clock_gettime` for your specific platform. (I think this would be the easiest way to have libcxx pick up your `clock_gettime` function and provide all the C++ chrono functionality on top.)

Also note that in theory it's not always necessary for all this to be decided at libc/libcxx compile time. For example, if you enable `posix-io` in picolibc, it will provide a file IO implementation (e.g. `fopen`), _assuming_ `open`, `close`, `read`, `write`, `lseek` are defined symbols. Importantly, the resolution of these symbols is not done until final link time, so they don't have to be defined during libc/libcxx compilation, and you can instead just define them in your application code, and have the linker figure it all out. (Note that I again could not get this to work because libcxx expects some headers for filesystem support that picolibc does not provide, but at least in theory this is how this should work.)

This deferred symbol resolution method could maybe work for some cases (e.g. clock and filesystem) and then we could enable these unconditionally and expect the linker to just throw the code out if it's not being used. (But not for some others, e.g. locales probably incur extra code size on printf which the linker can't just remove.) Also note that this is still somewhat theoretical, as I noted above in practice there are still some kinks.
