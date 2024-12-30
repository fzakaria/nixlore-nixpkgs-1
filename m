From: "powpingdone" <powpingdone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr-1.7.20 failed with exit code 2 after 11s in buildPhase
Date: Mon, 30 Dec 2024 01:00:33 +0000
Message-ID: <368161.c2564926418@nixpkgs.nixlore.dev>
In-Reply-To: <368161@nixpkgs.nixlore.dev>
References: <368161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368161#issuecomment-2564926418
X-GitHub-Login: powpingdone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rather random issue with this patch, the patches for the files in `/lib` is DOS line endings, while the stuff in `/src` is UNIX. Split it up, `unix2dos` the `/lib` patches, and apply via `--binary` or whatever.
