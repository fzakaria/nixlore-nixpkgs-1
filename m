From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic doesn't break stale locks
Date: Thu, 16 Nov 2023 01:35:16 +0000
Message-ID: <267690.c1813605258@nixpkgs.nixlore.dev>
In-Reply-To: <267690@nixpkgs.nixlore.dev>
References: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690#issuecomment-1813605258
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also wary of auto-removing locks at the start of a backup job, even as an option in this module. I think leaving it to the user to verify that the lock belongs to a dead operation, then manually run `restic unlock` on their repository is the proper course of action in these scenarios. If we just blindly unlock a repository, we risk data loss on it. I don't think this is a bug, given that interrupted backups are themselves edge cases.
