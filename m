From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 10:30:19 +0000
Message-ID: <316431.c2191356701@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2191356701
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm a bit concerned about the long download times.
If someone used `nix-collect-garbage`, the tarball would probably get cleared out, since it's a build-time only dependency. Then, if the package needed to be rebuilt, it would need to fetch the tarball again, which is painfully long.
Let's hope whoever uses this package uses the stable branches, where things don't get rebuilt so often.

*It might be possible to hack together something where we symlink the tarball's files instead of copying them into the main package. This way they should not get cleared. What do you think, is it worth trying?*
