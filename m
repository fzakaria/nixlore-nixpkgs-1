From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 08:32:41 +0000
Message-ID: <318226.c2254394459@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254394459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  so need to thread cmake2 in there as well or else the addCMakeParams gets clobbered and the wrong env var gets set.

M'hm this sounds like we want to put a guard around https://github.com/NixOS/nixpkgs/blob/55575065f591c8c000412c62bd612a10c9d571cc/pkgs/by-name/cm/cmake/setup-hook.sh#L146

Something like
```bash
if (( "$hostOffset" < 0 )); then 
    addEnvHooks "$targetOffset" addCMakeParams
fi
```
...would prevent the hook from running from buildInputs' cmake. Anyone know a good reason not to do that?

Also if we're propagating a path with a hook like this, maybe we want to add some sort of a `#pragma once`
