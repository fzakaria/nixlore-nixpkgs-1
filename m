From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Thu, 29 May 2025 20:26:06 +0000
Message-ID: <410796.c2920499452@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2920499452
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I know why `unstableGitUpdater` is not an acceptable solution?

To my knowledge, it doesn't work well with multiple fetchers in one file like that. You'd also be missing the new attrname that's required for the nixpkgs-update bot to even discover it. Refactoring to multiple files helps maintainability. `nix-update` supports overriding the filename and is, as described above, more efficient
