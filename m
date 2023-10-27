From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Fri, 27 Oct 2023 22:23:40 +0000
Message-ID: <263111.c1783573429@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1783573429
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing - you're using both `lib.optional` and `lib.optionals` in there - the former is not recommended due to its poor error handling, so the better way is something like this:

1. add `inherit (lib) optionals;` to the top `let` bit
2. reference just `optionals` (without the lib) everywhere you are currently using `lib.optionals`
3. change existing `lib.optional` to `optionals` and make the 2nd parameter a list
