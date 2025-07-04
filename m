From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 04 Jul 2025 14:04:19 +0000
Message-ID: <417048.c3036396918@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3036396918
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the packaging to include electron's binaries, instead of only the resources folder with a wrapper. This fixes the backup plugin (possibly others too, another one was mentioned in the AUR package's comments).

`--no-sandbox` is required, otherwise it immediately crashes with SIGILL, as it tries to load `chrome-sandbox`.

I also added libGL to LD_LIBRARY_PATH in the wrapper. This fixes a bunch of errors on startup that don't prevent the app from running, but might affect gpu acceleration I guess.

There might be better solutions, let me know if anyone has another idea. But it does work like this.
