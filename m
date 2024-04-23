From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Tue, 23 Apr 2024 20:57:49 +0000
Message-ID: <306371.c2073432084@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#issuecomment-2073432084
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: performance, it seems like passing the path unaltered (as I do in this PR) is close to zero cost for any use cases that don't do anything with `dir`. The benchmarks seem to confirm this.

> In your example, it would have to recurse throughout all bin directories, even though they won't be included in the result.

I'm a little confused... doesn't fileFilter already recurse through all directories? Since it passes every file to the predicate?
