From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph 18.2.4 broken with cryptsetup/dmcrypt
Date: Tue, 13 Aug 2024 04:37:26 +0000
Message-ID: <334227.c2285324442@nixpkgs.nixlore.dev>
In-Reply-To: <334227@nixpkgs.nixlore.dev>
References: <334227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334227#issuecomment-2285324442
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arghs, yes, it does need this patch *additionally*: https://github.com/ceph/ceph/commit/607eb34b2c278566c386efcbf3018629cf08ccfd

Otherwise it will still use `.match()` instead of `.search()` where the former requires the full string to match and the latter finds substrings.
I'll pull in that patch too.
*Edit*: as someone who is aware of computational complexity and backtracking in regular expressions, the "the regex pattern to more accurately capture version numbers" captures exactly the same version numbers but with a lot more backtracking and no word boundaries so it's *literally* the match/search difference that's relevant (although I appreciate the added tests). I just felt like I had to say that somewhere, because the old regex actually captured the pattern, the new one is *barely* more than `[0-9.]+`.
