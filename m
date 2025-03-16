From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Sun, 16 Mar 2025 14:27:00 +0000
Message-ID: <385402.c2727470028@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2727470028
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we replace zlib with zlib-ng here? https://about.gitlab.com/blog/2025/03/14/whats-new-in-git-2-49-0/#introduction-of-zlib-ng

Good shout. I've just done some quick tests and it seems to work as a drop-in replacement. The closure, even for gitMinimal, still includes the regular zlib library, because it's pulled in by curl, but it's only an extra 176 kiB on the total closure size.

I'll update the PR now with a new commit to add zlib-ng; I'm just going to fix it unless someone thinks there's a compelling argument for making this overridable.
