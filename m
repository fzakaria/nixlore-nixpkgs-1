From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choose-gui: fix build
Date: Wed, 13 Nov 2024 01:10:55 +0000
Message-ID: <355550.c2472082750@nixpkgs.nixlore.dev>
In-Reply-To: <355550@nixpkgs.nixlore.dev>
References: <355550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355550#issuecomment-2472082750
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backed out the pin, I had thought it was necessary, but after a test it doesn't seem to impact anything. The error occurred because for some reason, the build was trying to use the `$HOME` variable -- which defaults to `/var/empty` if it's not set. So the pinning was unnecessary.

Please let me know if I should change this further. :smile:
