From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_topiary:_0.3.0_=E2=86=92_0.4.0?=
Date: Fri, 13 Sep 2024 15:44:20 +0000
Message-ID: <340964.c2349255454@nixpkgs.nixlore.dev>
In-Reply-To: <340964@nixpkgs.nixlore.dev>
References: <340964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340964#issuecomment-2349255454
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> topiary won’t be the last package needing a submodule like this.

Indeed.  I believe the sensible thing to do here, is fix `fetchgit` to more reliably find a given commit hash from the remote repo.  Unfortunately, I don't currently have the [spoons] to deal with its `builder.sh`, or to start a conversation about rewriting `fetchgit`'s builder in a more-structured language.

Note that fetching based on a named reference is not affected, including anything using the common pattern `rev = "refs/tags/{version}"`, which is likely why the issue isn't occuring more frequently.

[spoons]: https://butyoudontlooksick.com/articles/written-by-christine/the-spoon-theory/
