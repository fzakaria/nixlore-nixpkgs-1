From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Wed, 16 Oct 2024 07:52:23 +0000
Message-ID: <348417.c2415996119@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2415996119
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from the upstream tags page, it seems like the switch from pyqt5 to pyqt6 happened at 0.0.16. Perhaps for the time being we could bump it form 0.0.12 to 0.0.15? [Assuming pyqt5 isn't broken].

I think it's just they forgot to remove `pyqt5` from the list of dependencies. The actual codebase switch to `pyqt6` happened much earlier in  https://github.com/johnfanv2/LenovoLegionLinux/commit/f5cf184d5faf80a26bb9d430df0d1a2cf2563c10

Rebasing this PR and the [pyqt 6.8 update PR](https://github.com/NixOS/nixpkgs/pull/348697) on top of master, I could successfully build `lenovo-legion`, so it seems to me that we just need to wait until that's merged.

Also, we should probably switch to building this using `qt6` and remove the dependency on `qt5` and `pyqt5`.
