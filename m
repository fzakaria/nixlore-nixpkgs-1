From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.morph-browser: 1.1.1 -> 1.1.2
Date: Sun, 26 Jan 2025 15:13:21 +0000
Message-ID: <375912.c2614463948@nixpkgs.nixlore.dev>
In-Reply-To: <375912@nixpkgs.nixlore.dev>
References: <375912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375912#issuecomment-2614463948
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lomiri fails to start up in aarch64 VM tests. Confirmed on my aarch64 machine, same issue on master though. Will try to debug that separately, please ignore it for this PR (everything works on x86_64, so the bump itself should be fine).

Edit: I'm *pretty* sure this is an issue with the Mir startup being too slow on both of these machines, and hitting a 10s timeout in QtMir:
- https://gitlab.com/ubports/development/core/qtmir/-/blob/de639c3a482ac6c59b9be02abb839a8c96158041/src/platforms/mirserver/qmirserver.cpp#L66-69
- https://gitlab.com/ubports/development/core/qtmir/-/blob/de639c3a482ac6c59b9be02abb839a8c96158041/src/platforms/mirserver/qmirserver_p.cpp#L107-118

I don't run these tests on my aarch64 hardware all that often because it's not that powerful, and the aarch64 OfBorg builder likely went through a downgrade when it was revived that makes it run into this now. Check if bumping the timeout fixes it…
