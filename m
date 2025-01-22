From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.1 -> 0.7.2
Date: Wed, 22 Jan 2025 17:02:16 +0000
Message-ID: <375824.c2607787260@nixpkgs.nixlore.dev>
In-Reply-To: <375824@nixpkgs.nixlore.dev>
References: <375824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375824#issuecomment-2607787260
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why ofborg is failing to build the package

Interesting:

```
  Failed NexusMods.Games.StardewValley.Tests.StardewValleyInstallersTests.CanInstallMod(filename: "Portraits_for_Vendors.zip") [813 ms]
  Error Message:
   VerifyException : Directory: /build/NexusMods.App/tests/Games/NexusMods.Games.StardewValley.Tests
NotEqual:
  - Received: StardewValleyInstallersTests.CanInstallMod_filename=Portraits_for_Vendors.zip.received.txt
    Verified: StardewValleyInstallersTests.CanInstallMod_filename=Portraits_for_Vendors.zip.verified.txt
```

I also don't have this error locally...

Maybe we should add `"NexusMods.Games.StardewValley.Tests.StardewValleyInstallersTests.CanInstallMod"` to `disabledTests`?

Scrolling through the log, there's a few errors like `Failed to start a process with file path 'xdg-settings'` (also for `xdg-open`), but I think these are unrelated.
