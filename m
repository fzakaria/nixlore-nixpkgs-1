From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Command `librewolf` launch tor-browser instead when another `tor-browser --allow-remote` instance exist
Date: Tue, 03 Dec 2024 14:39:30 +0000
Message-ID: <354033.c2514753906@nixpkgs.nixlore.dev>
In-Reply-To: <354033@nixpkgs.nixlore.dev>
References: <354033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354033#issuecomment-2514753906
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is fixed by using a new profile in `librewolf` (with unknown reason).
`librewolf-unwrapped` works because it creates a new profile.

My work around is launching `librewolf` with `-P` flag and create a new profile, then quit librewolf without opening the browser.
Then in `~/.librewolf`, transfer all the files from the old profile to the new profile.
Then use `librewolf -P` again, select the new profile to launch librewolf.
It mysteriously solve the problem.
