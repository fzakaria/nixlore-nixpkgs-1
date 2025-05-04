From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: work around gcc -B bug
Date: Sun, 04 May 2025 22:14:46 +0000
Message-ID: <404217.c2849467832@nixpkgs.nixlore.dev>
In-Reply-To: <404217@nixpkgs.nixlore.dev>
References: <404217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404217#issuecomment-2849467832
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misread the source code; collect2 [only adds the target suffix when searching `$PATH`](https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849461888), not when searching `$COMPILER_PATH`. So the only way forward (at least for gcc) is #400734... I'm sad that clang has to suffer from gcc's horrible behavior, and in the future I think a better fix would be to create an intermediary derivation with symlinks to the bintools-wrapper but named without the targetPrefix... but I've had enough for now.
