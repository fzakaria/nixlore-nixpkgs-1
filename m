From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the update-lingering activation script to not fail when a user is removed
Date: Sun, 03 Mar 2024 13:58:28 +0000
Message-ID: <292847.c1975173028@nixpkgs.nixlore.dev>
In-Reply-To: <292847@nixpkgs.nixlore.dev>
References: <292847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292847#issuecomment-1975173028
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think defaulting to just removing the file is the right fix for this. If the user still exists their session won't be terminated and any services/timers/etc. under their slice will continue to run.

Manual removal should only be the action taken if the user doesn't exist anymore, rather than the default.
