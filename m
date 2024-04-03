From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Wed, 03 Apr 2024 14:06:01 +0000
Message-ID: <291339.c2034719617@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2034719617
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following a lot of experimentation, the fix to `g-r-d` and `Remote Login` turned out to be so simple! The primary issue was that a `gnome-remote-desktop` user and group was not being created. After manually creating the user and group, though, the system-wide `g-r-d` service times out due to the `g-r-d` package not being added as a `dbus` package. With this change, the service successfully started, but the options under the `Remote Login` panel of `g-c-s` were still greyed out upon enabling, giving a `polkit`-related error. I then finally added `g-r-d` to environment.systemPackages, and the `Remote Login` options started working! The PR to fix this is #301246.
