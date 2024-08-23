From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Fri, 23 Aug 2024 21:06:37 +0000
Message-ID: <334243.c2307811265@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2307811265
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode the reason is not to prefer kext over driverkit, it's the need for kext in old macos versions:
```
    macOS Sierra (10.12)
    macOS High Sierra (10.13)
    macOS Mojave (10.14)
    macOS Catalina (10.15)
```
As reported [here (karabiner-kext repo)](https://github.com/pqrs-org/Karabiner-VirtualHIDDevice-archived)
Also the linked repo isn't maintained anymore as development migrated to [driverkit](https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice)

We could disable support for those platform (so the kext branch is never called/built) until we find a solution to deal with the impurity?
At least we are going to have a working package for majority of new systems and worry about old system in the future?

@jian-lin @bmanuel what do you think about this way of proceeding?
