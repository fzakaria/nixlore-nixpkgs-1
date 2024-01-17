From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: fix on aarch64-darwin
Date: Wed, 17 Jan 2024 21:46:10 +0000
Message-ID: <281218.c1896924347@nixpkgs.nixlore.dev>
In-Reply-To: <281218@nixpkgs.nixlore.dev>
References: <281218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281218#issuecomment-1896924347
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a commit to Simply Disable The Broken Tests.

Diagnosis:
- `test_libmix_differences` possibly a consequence of us having different bintools
- `test_item_rdb` definitely not our fault, seems to be broken due to rdata version differences or something of the sort
- `test_trim_stderr_in_command` probably caused by /dev/stderr being weird in the sandbox or something like that, definitely straight up our fault.

I have written a bug report to file upstream and will do so when I get a Debian salsa account. *sighs at antispam*
