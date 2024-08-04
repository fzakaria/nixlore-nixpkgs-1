From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Sun, 04 Aug 2024 22:20:22 +0000
Message-ID: <326406.c2267792172@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2267792172
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the refactor related solving cases like mine so that no workaround would be required? Is there something I can do until it lands?

As part of the Darwin refactor, the following SDKs will be added: 10.12.2, 10.13.2, 10.14.6, 10.15.6, 11.3, 12.3, 13.3, 14.4. I assume one of those should have the APIs you need.

There are two parts to the refactor:

1. Moving all SDKs to a common pattern. This is where the “refactor” originates. There are currently three different ways of building the SDKs, and only one of them incorporates any of the source releases. Historically, updating the SDK is very difficult. The new pattern makes this easier and incorporates the source releases in all SDKs.
2. Improving the usability of non-default SDKs. There are two ways to do it currently: `apple_sdk_11_0.callPackage` and `overrideSDK`. Neither is capable of working generally for all cases. That’s what motivated me to expand the refactor from just consolidating SDKs to a common pattern to improving the way they are used in nixpkgs.

Once the refactor lands, overriding SDKs will work by adding the required SDK as a build input. The SDK has all the required frameworks and `xcrun`. If multiple SDKs are used (e.g., propagated from a dependency), the highest one will be used. It is also possible to set the deployment target. The hook follows the same rules to determine which version is set (e.g., Qt could propagate an 11.0 deployment target because it requires 11.0). The old frameworks will be kept for compatibility, but they’ll be stubs. They’ll be deprecated and removed over the next few years to minimize breakage.

```nix
buildInputs = lib.optionals stdenv.isDarwin [ apple-sdk_14 (darwinMinVersionHook "10.15") ];
```

Unfortunately, there’s probably not much you can do until this lands. You might be able to use xcodeenv, but I’m not very familiar with it.

> I have time. I just follow your darwin Updates thread in discourse and thought I give it a try. `materialx` (and some packages related to `blender`) benefit from newer frameworks to access hardware based acceleration and I give it a try from time to time 😉
> Maybe `materialx` would be a good test case. If I can help test stuff, just let me know 👍

I confirmed that MaterialX built using the above build inputs. Checking the shared objects in the result shows they are linked against the 14.4 SDK.

I have the SDKs building and some packages building with them (now including MaterialX). It’s possible the refactor could make the next staging-next cycle, but that’s very unlikely. The one after is more likely, and making 24.11 is almost definitely. I still need to implement the hooks to implement resolution and get the bootstrap working.
