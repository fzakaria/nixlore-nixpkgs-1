From: "szaffarano" <szaffarano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_bluez:_5.75_=E2=86=92_5.76?=
Date: Fri, 28 Jun 2024 07:03:29 +0000
Message-ID: <322127.c2196274407@nixpkgs.nixlore.dev>
In-Reply-To: <322127@nixpkgs.nixlore.dev>
References: <322127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322127#issuecomment-2196274407
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want to pick [bluez/bluez@5ebaeab](https://github.com/bluez/bluez/commit/5ebaeab4164f80539904b9a520d9b7a8307e06e2) as otherwise most HID devices break in funny ways.

But [the bug](https://github.com/bluez/bluez/issues/880) you pointed out [already exists in 5.75](https://github.com/bluez/bluez/blob/5.75/profiles/input/hog-lib.c#L905) (this is the nix package version for both stable and unstable channels).

Maybe instead of making the release based on this commit, we could wait until `v5.77`, or since the bug is still present in the current nix package, do this release and be aware of `v5.77` to do a new release as soon it's available. As you wish (from my side, I override the package in my local environment because of [this issue](https://github.com/bluez/bluez/issues/815),  then it's fine to me to wait.

Thanks
