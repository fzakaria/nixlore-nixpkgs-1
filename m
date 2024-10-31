From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Thu, 31 Oct 2024 14:08:45 +0000
Message-ID: <352608.c2449945517@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#issuecomment-2449945517
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically VirtualBox is a channel blocker through the OVA. But it’s broken precisely because of Open Watcom weirdness, so we’re switching to either using the precompiled assembly sources they provide and/or removing it from the channel blockers.

For 7zz, it looks like it is only used on `x86_64-linux`:

```nix
  # Only used for Linux's x86/x86_64
, uasm
, useUasm ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86)
```

Probably we could just disable that on all platforms and let it be slower?
