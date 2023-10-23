From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] buildFHSEnv: disable security features by default
Date: Mon, 23 Oct 2023 18:18:39 +0000
Message-ID: <262726.c1775760916@nixpkgs.nixlore.dev>
In-Reply-To: <262726@nixpkgs.nixlore.dev>
References: <262726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262726#issuecomment-1775760916
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would people rely on the security features added in NixOS 23.05? They weren't advertized in the release notes. The release notes made it sound like the transition was backward compatible, and that users should report bugs if that wasn't true. And there were bugs, and this PR makes up for that broken promise (AFAICS).

I quickly tested all apps on release-23.05 that are directly using buildFHSEnv and found 2 that misbehave:

* android-studio: ugly font rendering
* pdfstudio: ugly font rendering

(Also, the Quartus GUI is completely broken by bubblewrap + security features, but it's still using the old chroot implementation in release-23.05 (until https://github.com/NixOS/nixpkgs/pull/260906).)

So not a lot. But that's very light testing :smile: However, based on the https://github.com/NixOS/nixpkgs/pull/253982/commits/c945723356c17f0570217dedefac645721d6fb70 commit message, there is potentially more subtle breakages going on here, and I'd rather not have to spend time on that.

NixOS 23.11 might be only a month away, but from the looks of it I might have to use 23.05 for many months (due to ... reasons).
