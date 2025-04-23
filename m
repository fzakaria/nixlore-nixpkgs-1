From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Wed, 23 Apr 2025 15:40:51 +0000
Message-ID: <400745.rc2056346516@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2056346516
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,65 +1,84 @@
> [...]
>  
> -    runHook postInstall
> -  '';
> +      for systemLib in "''${!systemLibs[@]}"; do
> +      install_name_tool -change "/usr/lib/swift/$systemLib" "${swift.swift.lib}/${swift.swiftLibSubdir}/$systemLib" "$out/bin/mas"
> +      done
> +      install_name_tool -rpath "${masRpathOrigin}" "${swift.swift.lib}/${swift.swiftLibSubdir}" "$out/bin/mas"
> +    '';

> Is there any simple way for users to install `libswift_Concurrency.dylib` into `/usr/lib/swift`, assuming mas will be able to use it from there?

No, that’s an immutable system directory. I’m not sure using the Swift runtime libraries from another Xcode version is supported, either, since they might conflict with the system’s Swift runtime. The Apple‐supported thing has always been distributing the backdeploy library with the application.

> I don't really know much about setting up .pkg installers. If I had to distribute the dylib with mas, what version of the dylib should I use for macOS 10.15 & what for 11? Where can I obtain it/them?

I think Xcode at least used to handle it out of the box, and it looked like you could use `swift-stdlib-tool` to do it manually from the command line in the past, but seemingly no longer. My understanding is that they reduced support for concurrency backdeploy in Swift 6. The library is still present at `$(xcode-select -p)/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift-5.5/macosx/libswift_Concurrency.dylib`, and I suppose that if you’re targeting OS versions that have Swift runtimes of that vintage it should just work? But I think you’d have to bundle it manually, [as in the linked blog post](https://nonstrict.eu/blog/2023/using-async-await-in-a-commandline-tool-on-older-macos-versions/0), and hope for the best. I assume it’s the same `.dylib` for all supported versions, as it lists 10.9(!) as the deployment target in the `.dylib`.

There’s also a `libswiftCompatibilityConcurrency.a` in the Swift 6 library directory. Maybe that’s meant to be included automatically? That’s a static library so it wouldn’t require shipping a separate `.dylib`. I assume you have the deployment target configuration set up so that it targets macOS 10.15 and whatever version of the Swift runtime that had? [Apple’s documentation](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/compatibility/) says:

> Concurrency requires the Swift 5 language mode and a version of the Swift standard library that provides the corresponding concurrency types. On Apple platforms, set a deployment target of at least iOS 13, macOS 10.15, tvOS 13, watchOS 6, or visionOS 1.

The other alternative would be making your use of the concurrency features conditional on the runtime OS version, I suppose. But it seems like it’s not meant to be necessary.

> I'd prefer to not unnecessarily install the dylib on macOS 12+. Can mas have one installer that only installs the appropriate dylib on macOS 10.15, the appropriate dylib on macOS 11, and nothing on macOS 12+?

I’m not sure. I don’t really know much about `.pkg` installers.

> How many mas users run macOS 10.15 or 11? I'd imagine that they'd have upgraded to 12+ if possible for their Mac, because mas is all about keeping software up to date. If this is just for 10 people around the world, it might be simpler to just have provide instructions about installing/copying `libswift_Concurrency.dylib` into `/usr/lib/swift`.

Probably few; we don’t have version telemetry ourselves, but [everything I’ve found online](https://github.com/NixOS/nixpkgs/pull/352129) suggests that most people are on recent versions of macOS. It’s not a problem for us to package software that only works on newer versions of macOS than the 11.3 baseline we’re targeting for our upcoming stable release, and we plan to raise the required version further in line with Apple’s supported versions for the stable release after that. If you don’t want to spend energy on old versions of macOS, I think it’s totally fine to raise your deployment target and documented expectations, but of course you know your userbase better than us. Presumably users happy with old versions of macOS are also likely to be happy with old versions of `mas`, if they still work.

Copying into `/usr` will never work though, since SIP prevents users from modifying the operating system.
