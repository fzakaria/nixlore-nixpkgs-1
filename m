From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.11] merkuro-calendar segfaults
Date: Sun, 31 Dec 2023 13:06:28 +0000
Message-ID: <277742.c1872944657@nixpkgs.nixlore.dev>
In-Reply-To: <277742@nixpkgs.nixlore.dev>
References: <277742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277742#issuecomment-1872944657
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there appear to be quite a few merkuro-calendar (previously named kalendar) crashes reported upstream: https://bugs.kde.org/buglist.cgi?bug_status=__open__&content=crash&no_redirect=1&order=Importance&product=Merkuro&query_format=specific

This one in particular appear to have crashed in a similar area of code: https://bugs.kde.org/show_bug.cgi?id=475656

Several of them mention the `LANG` environment variable having an effect on whether it crashes. Is it set on your system, and if so, what is it set to? Does setting it to a different locale affect whether it crashes?

Are you able to run it under plasma wayland to see if the crash is reproducible there?

Basically anything that narrows down the conditions under which it crashes might help us work out what the issue is, whether it's an upstream bug or a problem with how we package it on NixOS. Unfortunately, with KDE services, Qt/Qml and various other bits all potentially at fault, its such a complex system that it can be very difficult to isolate and fix the actual problem.

Thanks for taking the time to report the issue. I appreciate how frustrating and time consuming it can be to be trying to work out why software crashes instead of just using it.
