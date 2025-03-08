From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Sat, 08 Mar 2025 11:40:11 +0000
Message-ID: <386680.c2708225567@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#issuecomment-2708225567
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in agreement with @Scandiravian about not copying everything. I don't think we should copy the whole repository and eat up a bunch of disk space just on the off chance that it might break something down the line.

On the other hand, the `NODE_PATH` seems to be an actual fix as the one currently in use by #386354 doesn't exist.
(Turns out this is not something the update broke, but already broken upstream. Interestingly, it still worked, as far as I know? Either Node finds the module directory some other way, or it isn't even needed.)

Anyway, I don't care which PR wins the race, I would just prefer the `NODE_PATH` from this one with the copy logic from the other on.(Or someone looks into why the wrong 'NODE_PATH` still worked and if we even need to set it)
