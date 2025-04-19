From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of deprecated apple_sdk frameworks
Date: Sat, 19 Apr 2025 21:08:50 +0000
Message-ID: <398707.c2816867309@nixpkgs.nixlore.dev>
In-Reply-To: <398707@nixpkgs.nixlore.dev>
References: <398707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816867309
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the effort validating this work @emilazy!

Addressing comment point by point:

1. I've reverted libGL overrides to stdenv. We can revisit this later.
2. `libobjc` is left out of scope. There are some additional cleanups that I'd like to follow up on later related to Darwin, e.g. removing injection of libiconv for isDarwin. I understand that `libobjc` is different, and frankly I have no good reason to separate it except expediency and that I haven't realized at first when I started working on my half-assed script that I should also handle it. Consider this PR the (major) part 1 of the effort.
3. On automation: sadly, I haven't approached writing the script I used to do the bulk of the job rigorously enough to cleanly separate pieces into eval-able commits. Practically speaking, we should consider this PR all manual labor, even if a machine was used to help with it.
4. I cleaned up empty lists for buildInputs and such. There were surprisingly not a lot of them.
5. Indeed I left some packages untouched where we have separate PRs for them; to avoid some conflicts. It's intentional.
6. Cleaned up the newlines.
7. Updated the commit message and PR title.
