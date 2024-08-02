From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix silently fails, making updating dotnet packages impossible
Date: Fri, 02 Aug 2024 13:51:30 +0000
Message-ID: <331648.c2265449386@nixpkgs.nixlore.dev>
In-Reply-To: <331648@nixpkgs.nixlore.dev>
References: <331648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331648#issuecomment-2265449386
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just asked because I don't see `Writing lockfile` anywhere in the code.

It's possible there's some rare situation where `jq` doesn't read all the output from `curl`.  It might even be connection dependent.  I probably wouldn't want to ignore errors from curl, but reading the whole thing into a temporary file might be a good idea, or just specifically ignoring exit code 23.
