From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[24.05]_backport_gradle:_8.7_=E2=86=92_8.8?=
Date: Mon, 02 Sep 2024 02:29:27 +0000
Message-ID: <338608.c2323657289@nixpkgs.nixlore.dev>
In-Reply-To: <338608@nixpkgs.nixlore.dev>
References: <338608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338608#issuecomment-2323657289
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master currently carries gradle 8.8 and can generally be expected to carry the newest version quite soon after release at all times (again, best effort), so this doesn't really make sense to do on master. What does often make sense on is the other way around: keeping an older version available.

As I said though, please first consider using nixpkgs-unstable before dealing with backporting stuff to a channel that should change as little as possible.  
Don't let the "unstable" scare you, it just means that breaking changes don't happen at coordinated points in time but rather simply as they come. Some unintended breakage can fall through the cracks (slightly more than on stable I'd say) and that can cause clear issues for a week or two at a time at worst but, as I said, you should pin specific revisions anyways and simply wait a few days to a week for such issues to be resolved before you move the pins for real. During that time, everything keeps working with the previous revision of course due to Nix' reproducibility guarantees.
