From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Thu, 17 Oct 2024 14:44:14 +0000
Message-ID: <347792.c2419751670@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2419751670
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure the segfault is actually muvm's fault?

It feels like it based on the debug log output and that my shell says this:
```
[1]    302903 segmentation fault (core dumped)  ./result/bin/muvm sh
```

> I ran into the same issue at first but then realised it was just because muvm was using regular nixpkgs mesa, not Asahi mesa, since `replaceRuntimeDependencies` doesn't apply to packages you `nix build` without including in your system.

But I'm not using `replaceRuntimeDependencies`.

> After that I ran into muvm hardcoding the path to `systemd-udevd`, which I worked around with this patch + `replaceVars`:

Alright, I'll add that patch.
