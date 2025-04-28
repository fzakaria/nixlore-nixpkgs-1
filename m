From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Mon, 28 Apr 2025 11:20:48 +0000
Message-ID: <400930.c2834920047@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2834920047
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Versioned" was prolly the wrong word for describing this previously, since that implies smth like a `git`-managed repo to me... "fresh asset copy for every launched version" fits better :upside_down_face:

Submitted the change, please have a look. I suppose the message *could* be abit better, since the initial migration would be from a version-less `~/.local/share/edopro/` to `~/.local/share/edopro/41.0.1/`. Do you think that's worth addressing in the message?

---

Core loading is happy on aarch64 now, I *hope* I didn't miss anything necessary on basic x86_64-linux.

```
openat(AT_FDCWD, "/nix/store/kymsd7f8p92rygn186fxbn3fmm1xlbra-ocgcore-edopro-41.0.1/lib/libocgcore.aarch64.so", O_RDONLY|O_CLOEXEC) = 40
openat(AT_FDCWD, "//home/puna/.local/share/edopro/41.0.1/./repositories/delta-bagooska/bin/libocgcore.aarch64.so", O_RDONLY|O_CLOEXEC) = 40
```

Since upstream has defines for platforms we *technically* know as targets in Nixpkgs, I've added optimistic handling for those. Obviously untested though.
