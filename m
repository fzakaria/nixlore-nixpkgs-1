From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Thu, 23 Jan 2025 02:39:39 +0000
Message-ID: <371082.c2608726078@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#issuecomment-2608726078
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again @philiptaron! I accepted most of the comments.

Removing all `os.chdirs` was a nice change, you can see how I did that by explicitly constructing all paths.

Still not really feeling the error reporting stuff. As a test I introduced an error into `processItem` and ran it, and I got a perfectly comprehensible stack trace. `Pool.map` will rethrow exceptions from workers after all, I don't see why we need more than that.

I just tried out the latest version on my macOS machine and it still works.

Just squashed everything, I think it's ready to go.
