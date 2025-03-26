From: "thefeiter" <thefeiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: switch from using umask to install -m
Date: Wed, 26 Mar 2025 18:17:23 +0000
Message-ID: <393418.c2755376645@nixpkgs.nixlore.dev>
In-Reply-To: <393418@nixpkgs.nixlore.dev>
References: <393418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393418#issuecomment-2755376645
X-GitHub-Login: thefeiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm?? This is exactly the opposite of what is recommended in that issue: `install -m` is _not_ atomic, so this change is actually introducing a leak. `umask` instead ensures the files are created with the right mode from the beginning.

I have no deeper insights in what this causes actually, but all the linked MRs in this issue introduce the usage of install instead of umask/chown (https://github.com/NixOS/nixpkgs/issues/121293)

In combination with comment https://github.com/NixOS/nixpkgs/pull/389679#issuecomment-2738084897 I am now confused...
