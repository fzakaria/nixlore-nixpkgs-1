From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Tue, 24 Jun 2025 17:46:32 +0000
Message-ID: <419142.c3001366467@nixpkgs.nixlore.dev>
In-Reply-To: <419142@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#issuecomment-3001366467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changed to use the `unstableGitUpdater` since we are tracking commit by commit, of course, this will change if upstream does a tagged release.
- I submitted the 2nd patch upstream and it was accepted, so now we can drop that. I decided against suggesting the 1st patch because Ubuntu 22.04 only carries IMv6 in its repositories, so it doesn't make sense for upstream to change that. Pop-wallpapers will soon be superseded by cosmic-wallpapers anyway when the time comes afaik.

> Still LGTM but the `$(out)` -> `${placeholder "out"}` change got dropped somewhere.

Using `$(out)` avoids some gotchas you can get with `${placeholder "out"}`  as the value changes between phases. I consulted this post[^1] as well. It should only be used when Bash in not accessible or some other caveat that prevents the use of $out.

- 1: https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862

-----
- Rebased on current master
