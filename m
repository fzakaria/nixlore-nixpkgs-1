From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_ffmpeg=5F{4,6,7}:_Darwin_clean=E2=80=90ups_and_?= =?utf-8?q?improvements?=
Date: Sat, 26 Oct 2024 13:03:07 +0000
Message-ID: <351188.c2439575895@nixpkgs.nixlore.dev>
In-Reply-To: <351188@nixpkgs.nixlore.dev>
References: <351188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351188#issuecomment-2439575895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No; the SDK controls what functionality you *can* access, and the minimum version (“deployment target”) controls what functionality is *assumed* to be available. With the new SDK pattern, `apple-sdk_*` determines the former and `darwinMinVersionHook` determines the latter. If you try to use APIs that are not present in your minimum version, you get a warning in C‐family languages and an error in Swift. Some packages are badly‐written and use autoconf‐style static checks to determine API availability, so we default to the SDK corresponding to our minimum supported version by default to reduce the likelihood of programs failing to start on old OS versions, but software that is correctly written for macOS will do conditional runtime availability checks for features they use that are not present in the minimum OS version they support.

In the case of FFmpeg, they even have checks for versions below our current `x86_64-darwin` baseline of 10.12:

```
emily@yuyuko ~/D/ffmpeg ((66d61918))> rg '@available|__builtin_available'
libavfilter/vf_yadif_videotoolbox.m
199:    if (@available(macOS 10.11, iOS 8.0, *)) {
279:    if (@available(macOS 10.11, iOS 8.0, *)) {
315:    if (@available(macOS 10.11, iOS 8.0, *)) {
383:    if (@available(macOS 10.11, iOS 8.0, *)) {

libavcodec/videotoolboxenc.c
1207:    if (__builtin_available(macOS 10.13, *)) {
1629:        if (__builtin_available(macOS 10.10, *)) {

libavfilter/metal/utils.m
33:    if (@available(macOS 10.15, iOS 11, tvOS 14.5, *)) {

libavutil/hwcontext_videotoolbox.c
442:        if (__builtin_available(macOS 10.11, iOS 9, *))
455:        if (__builtin_available(macOS 10.13, iOS 11, tvOS 11, watchOS 4, *))
468:        if (__builtin_available(macOS 10.11, iOS 9, *))
480:        if (__builtin_available(macOS 10.13, iOS 11, tvOS 11, watchOS 4, *))
494:        if (__builtin_available(macOS 10.13, iOS 11, *))
501:        if (__builtin_available(macOS 10.11, iOS 9, *))
511:        if (__builtin_available(macOS 10.12, iOS 10, *))
517:        if (__builtin_available(macOS 10.13, iOS 11, *))
527:        if (__builtin_available(macOS 10.13, iOS 11, tvOS 11, watchOS 4, *))
548:        if (__builtin_available(macOS 12.0, iOS 15.0, tvOS 15.0, *))
624:    if (__builtin_available(macOS 10.8, iOS 10, *)) {

libavcodec/videotoolbox.c
953:#if defined(MAC_OS_X_VERSION_10_9) && !TARGET_OS_IPHONE && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_9) && AV_HAS_BUILTIN(__builtin_available)
955:        if (__builtin_available(macOS 10.9, *)) {
961:#if defined(MAC_OS_VERSION_11_0) && !TARGET_OS_IPHONE && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_VERSION_11_0) && AV_HAS_BUILTIN(__builtin_available)
962:    if (__builtin_available(macOS 11.0, *)) {
```

However, you did remind me that despite supporting *deploying* to old versions, FFmpeg doesn’t properly *build* with the ancient 10.12 SDK we currently default to on `x86_64-darwin`; they use a `typedef` that isn’t present and that we previously had to patch around. This is quite a common case; there is a lot of software like MoltenVK that supports quite old OS releases but expects a modern SDK to build with. I’ve now removed that patch, further reducing the Darwin‐related cruft 🎉
