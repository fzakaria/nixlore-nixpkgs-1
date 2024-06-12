From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 00:54:12 +0000
Message-ID: <319167.c2161861743@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2161861743
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, packages are not "on the system" in the same way that they are on other Linux distributions.  `libXNVCtrl-390.157` is part of your system profile, but is only in scope for packages that reference `libXNVCtrl`.  That PR actually reverted changes that put `libXNVCtrl` into `/run/opengl-driver/lib/`, and after my series of PRs around `libXNVCtrl` the only things that should be different are,
- `libXNVCtrl` provides a shared library, and
- `libMangoHud.so` has `${libXNVCtrl}/lib` on its `RPATH`

So it should be that the only way you could have `libXNVCtrl-390.157` in your system profile is if you have `mangohud` in your system profile.  Is this the case?
