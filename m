From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Thu, 20 Mar 2025 17:26:21 +0000
Message-ID: <391331.c2741185029@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2741185029
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My build machine runs with default `security.pam.loginLimits` and similar, so it is limited by whatever `nixbld` user is allowed to have by default (which, for me, `sudo --user nixbld1 /bin/sh -c 'ulimit -n'` says, is 1024).

That test tries to open a file 2048 times in a row, so it will always fail with the default `ulimit`s on my machine.

I guess it could be set to a higher value on Hydra or something. Or maybe newer kernels set the default `ulimit -n` higher?
