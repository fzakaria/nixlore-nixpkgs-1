From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: error="unauthenticated: unregistered runner" unless .runner is deleted
Date: Thu, 04 Jun 2026 10:09:33 +0000
Message-ID: <408019.c4621136633@nixpkgs.nixlore.dev>
In-Reply-To: <408019@nixpkgs.nixlore.dev>
References: <408019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408019#issuecomment-4621136633
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I had the same issue:
I updated my flake.lock from unstable and after the update from the gitea-runner, the .runner file was missing and I saw also:
`rm: cannot remove '/var/lib/gitea-runner/main/.runner': No such file or directory`.
I rolled back, backed up the .runner file, did the update again (with same effect) and created a new .runner from the backup. This was working, now it is running again. The .runner file keeps in place.
