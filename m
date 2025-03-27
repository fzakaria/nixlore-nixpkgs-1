From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 17:27:27 +0000
Message-ID: <393359.c2758892193@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2758892193
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## SDL1
SDL1 has been removed. remaining packages are now using SDL1_compat. Fedora did that switch two years ago, this should be mostly stable. SDL1 "plugin" packages were updated to include all the debian patches and are in a good state.

## SDL2
The switch SDL2 -> sdl2-compat in #393386 was just merged to staging. ffmpeg works. Other than that, sdl2-compat only affects select leaf packages that are each trivially fixable.

## Original Post:
I would love to have https://github.com/NixOS/nixpkgs/pull/393386. We'll already be shipping 25.05 without legacy SDL1, but shipping without legacy SDL2 would be nice. This is *not* a blocker, but considering outright replacing a core dependency can be breaking this wouldn't be backport-eligible.
