From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sketchybar: switch to apple-sdk_15
Date: Fri, 01 Nov 2024 19:59:34 +0000
Message-ID: <352620.c2452506995@nixpkgs.nixlore.dev>
In-Reply-To: <352620@nixpkgs.nixlore.dev>
References: <352620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352620#issuecomment-2452506995
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the confusion. Okay, let’s have a crack at explaining this again – and I do appreciate getting the opportunity to do so, because we need to figure out how to explain this to packagers!:

* The *SDK version* determines what APIs are available. `apple-sdk_n` requests the SDK for macOS *n* at minimum, which contains definitions for APIs supported by versions up to and including macOS *n*. Thus, with `apple-sdk_n` you cannot target APIs introduced in macOS *n* + 1, even based on runtime checks.

* The *deployment target* or *minimum version* determines what macOS version is *assumed*. It gets noted in executable files, and – critically – *disables* availability checks. So, for instance, if you set the minimum version to 14.0, then you are telling the compiler that you have no interest in running the executable on macOS 13; `if (@available(macOS 14, *))` will be a no‐op, and rather than the APIs you use inside such a block being weakly linked and conditioned at runtime based on the running OS version, the executable will simply fail to load on macOS 13 due to missing symbols. If you unconditionally use an API that requires a macOS version newer than your deployment target, you get a compiler warning, but it goes through (and the executable will fail to load on those old versions, unless you do your own weak linking tricks and runtime checks – MoltenVK does this).

* There is also some kind of notion of a *maximum version*, but I don’t really know why. It means that using APIs newer than that one will error out, I believe. In practice this is always set to the SDK version for us.

If you want to support building with the macOS 11 SDK, deploying down to 10.15, but optionally using APIs up to macOS 13, then you need to guard your `if (@available(macOS 13, *))` blocks with something like `#ifdef MAC_OS_VERSION_13_0`, because otherwise building with the macOS 12 SDK will fail due to the lack of definitions for those macOS 13 APIs. Sometimes this will look like `#if defined(MAC_OS_VERSION_13_0) && MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_VERSION_13_0` when people want to respect the maximum version thing.

tl;dr: Set the SDK so that all used APIs are available, even if they’re behind `#ifdef`/`@available`/`__builtin_available` checks; set the minimum version as low as it can go (whatever upstream says, or failing that the default if it will work, but if there are warnings about using newer APIs without an availability check then you should bump it unless you know they do their own separate runtime checks). Generally you will need to specify the SDK version more often than you need to specify the minimum runtime version.

Please do let me know if anything is still confusing, because honestly it’s fairly confusing and we need to figure out how to explain it to people.
