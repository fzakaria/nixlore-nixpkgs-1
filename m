From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Sun, 20 Apr 2025 21:22:49 +0000
Message-ID: <399467.c2817345641@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817345641
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`font_test` was the one that the original `pygame` was segfaulting on. Sounds to me like `pygame-ce` has both that issue _and_ the `surface_test` double-free one.

**Edit**: Still working on tracking down the issue - `git bisect` is being weird and returning a commit that does nothing but bump the version numbers, even though I can confirm that a previous commit has the issue too. ~~I think the merges are confusing it or something…~~

**Edit 2**: Nope, it was just failing earlier than I thought. This may take a while…
