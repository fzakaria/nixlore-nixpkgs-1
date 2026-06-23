From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Tue, 23 Jun 2026 18:00:45 +0000
Message-ID: <421299.c4782038193@nixpkgs.nixlore.dev>
In-Reply-To: <421299@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#issuecomment-4782038193
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version `1.1.2` is out btw and I updated my config to reflect it: https://github.com/arunoruto/flake/blob/main/packages/top-level/explo/package.nix

Main changes I would add (what I forgot previously):
- add a `ldflags = [ "-X explo/src/config.Version=${finalAttrs.version}" ];` so the final binary isn't stuck with the default "dev" string
- add a `doInstallCheck = true;` so we actually perform the version check...

Everything else is just a version string and hash update.
