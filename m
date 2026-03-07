From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: fix desktop notification and add tests
Date: Sat, 07 Mar 2026 23:38:51 +0000
Message-ID: <375649.c4017665590@nixpkgs.nixlore.dev>
In-Reply-To: <375649@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649#issuecomment-4017665590
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this work!

I've resolved some conflicts in https://github.com/jerith666/nixpkgs/commit/5bc1370cbde8ce04973ea91ad70d2e8d5be3a52b and fixed an issue where `earlyoom` could not launch `dbus-send` in https://github.com/jerith666/nixpkgs/commit/b3d2818f36003513f9120b6aa8a4f2dcea147a28.

The result does produce notifications on my system, but only `nixosTests.earlyoom.basic` passes for me.

The others fail when `makoctl` produces no output.  I'm not sure what the problem might be, but I do see this in the logs before the failure:

```
vm-test-run-earlyoom-notify> machine # [   14.096879] systembus-notify[954]: received d-bus signal on system bus
vm-test-run-earlyoom-notify> machine # [   14.098432] systembus-notify[954]: ↳ summary: earlyoom
vm-test-run-earlyoom-notify> machine # [   14.100408] systembus-notify[954]: ↳ body:    Low memory! Killing process 988 /nix/store/hlxw
```

maybe it'd be enough to just assert that those lines are present in the journal?

Anyway, feel free to integrate any or all of my work into this PR if you'd like!  :)
