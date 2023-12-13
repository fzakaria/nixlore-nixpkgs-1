From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Wed, 13 Dec 2023 11:40:10 +0000
Message-ID: <272426.c1853759747@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1853759747
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I fail at reading comprehension. Paring down the test to simply `getent hosts HOSTNAME` I can reproduce the failure to respond with the actual hostname (so networkd and legacy differed in more ways than one before 23.05, but that's another issue)


And it is sufficient to override `systemd.package` to fix the issue, reverting the upstream PR, so @arianvp is correct.

https://github.com/srhb/repro-resolved-host/blob/9c8118265cefbac317472c1644e142973bf34b85/flake.nix#L52-L63
