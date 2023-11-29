From: "lgoette" <lgoette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pulseaudio module
Date: Wed, 29 Nov 2023 19:01:08 +0000
Message-ID: <270677.c1832522831@nixpkgs.nixlore.dev>
In-Reply-To: <270677@nixpkgs.nixlore.dev>
References: <270677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270677#issuecomment-1832522831
X-GitHub-Login: lgoette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, it sounds weird to give a home directory 755 permissions but this is actually intended by pulseaudio as you can see here:
https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/blob/master/src/pulsecore/core-util.c#L1763-1771
Pulse sets the permission to 755 when running in system-wide mode and sets it to 700 otherwise.
