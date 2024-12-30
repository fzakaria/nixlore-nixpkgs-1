From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 15:43:07 +0000
Message-ID: <369421.c2565641054@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565641054
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freebsd.ports`' `fetchzip` fails because CGit returns 400 “Bad Request.” I guess cgit.freebsd.org only keeps prebuilt snapshots for a limited period of time.

Unfortunately, `fetchgit` also has [known issues] fetching commits by hash (rather than tag or other ref) but it still seems more-stable than soon-to-expire snapshots, so I'm switching it over.  (PS: Oops, I first forgot to set the commit hash  :sweat_smile: )

[known issues]: https://github.com/NixOS/nixpkgs/blob/e9a31f51468e43aaf8df79d10dca5a3d6447877b/pkgs/build-support/fetchgit/default.nix#L41-L59
