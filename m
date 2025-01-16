From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] install-grub.pl: support bindmounts
Date: Thu, 16 Jan 2025 23:47:47 +0000
Message-ID: <374398.c2597137189@nixpkgs.nixlore.dev>
In-Reply-To: <374398@nixpkgs.nixlore.dev>
References: <374398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374398#issuecomment-2597137189
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the code in `GetFs` was originally added in #3961 to replace `df -T`. `findmnt` uses `/proc/self/mountinfo` internally though, so it shouldn't have the same problem `df -T` originally did.

See: 
- https://github.com/util-linux/util-linux/blob/v2.40.4/misc-utils/findmnt.c#L1807-L1808
- https://github.com/util-linux/util-linux/blob/v2.40.4/misc-utils/findmnt.c#L1004-L1012
- https://github.com/util-linux/util-linux/blob/v2.40.4/include/pathnames.h#L99
