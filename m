From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 09:06:07 +0000
Message-ID: <403889.c2849096957@nixpkgs.nixlore.dev>
In-Reply-To: <403889@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#issuecomment-2849096957
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, checked under Linux with `strace` and seems it accesses the data out of the build environment.

```
statx(AT_FDCWD, "/home/phodina/.local/share/oakctl", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFDIR|0755, stx_size=4096, ...}) = 0

```

So if it works under Linux does that mean the environments are not configured correctly on the darwin system? As then it should also fail on Linux, right?
