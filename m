From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Fri, 03 May 2024 18:36:12 +0000
Message-ID: <306216.c2093556179@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#issuecomment-2093556179
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you could move this to `pkgs/by-name`. I think using `libsForQt5.callPackage` is not needed, and you can maybe directly extract packages from `libsForQt5`. Could you try ?

I applied all the suggested changes and tested the package on `x86_64-linux`, everything should work as intended. Here is a list of what I did:
- move to `pkgs/by-name`
- avoid using `libsForQt5.callPackage` by extracting packages from `libsForQt5`
- getting hash from `finalAttrs.version`
- remove unused cmake flags
- patching with `substituteInPlace`
- add `kmod` to build inputs

@nim65s con you confirm the pool request looks fine to you now?
