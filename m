From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Tue, 08 Oct 2024 03:26:47 +0000
Message-ID: <346922.c2398699376@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-2398699376
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Switching to `077` could be disruptive to users that are inadvertently relying on `022` in scripts/etc, so I think we should consider putting this change behind a `stateVersion` check, even though it is a bugfix. It would be difficult for users to check their configs for any possible breakage just by reading a release note. We can add an option so that users on an old `stateVersion` can upgrade safely.
