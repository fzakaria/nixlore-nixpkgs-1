From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 20:01:53 +0000
Message-ID: <397604.c2817318478@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2817318478
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--add-flag` is a much simpler task yes. Less satisfying but much simpler. I personally feel `--add-flags` creates a lot of debt at the use site with the bug left in it, a lot of code spent removing all possible spaces from commands, and its used like, EVERYWHERE, so that's a lot of tech debt. That was my main motivation was to address that, and to remove footguns for people trying it out used to makeShellWrapper. I would bet that 100 lines of code here would save a lot more than 100 lines of time for others, but I may be wrong, and it doesn't necessarily matter all that much.

General conversion to `--add-flag` would address most of those problems. When I add that I will update both makeShellWrapper and makeBinaryWrapper to include the new flag. Since they are already separated as arguments, that is a much simpler task.

It was the last iteration for a reason, no good could come of going much further. Although its definitely neat and I'm quite fond of it regardless.
