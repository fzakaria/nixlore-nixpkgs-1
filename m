From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No copy closure with --target-host and --use-remote-sudo
Date: Fri, 29 Mar 2024 14:05:12 +0000
Message-ID: <299996.c2027293322@nixpkgs.nixlore.dev>
In-Reply-To: <299996@nixpkgs.nixlore.dev>
References: <299996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299996#issuecomment-2027293322
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, first issue was because Nix [hard-codes](https://github.com/NixOS/nix/blob/90f51894511528a5219d90eeaf13a4dc32abfa15/src/libstore/ssh.cc#L11) `localhost` to some kind of “fake” SSH 😠 . If I switch to 127.0.0.1, I get an issue with unsigned paths, presumably because `nix-copy-closure` doesn’t do anything with sudo. So there is still a bug here.
