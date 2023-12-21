From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: refactor into a FOD
Date: Thu, 21 Dec 2023 01:20:03 +0000
Message-ID: <275742.c1865344696@nixpkgs.nixlore.dev>
In-Reply-To: <275742@nixpkgs.nixlore.dev>
References: <275742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275742#issuecomment-1865344696
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like this change (as in other similar PRs) as it can lead to silent breaks such as #204925. We've done the treewide rewrite the opposite way to this PR last year, and currently `fetchzip(.|\n)*postFetch` matches no more than 20 occurrences in the entire nixpkgs tree. I also don't like passing `meta` to `fetchzip` either, as it's quite unintuitive and undocumented.

That being said, I don't think the interface of `fetchzip` would change sooner or later, so this kind of change is still mergeable, I think?
