From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 24 Feb 2026 20:01:59 +0000
Message-ID: <379864.c3954423912@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3954423912
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work. Your PR was first and they've not responded so far, so I'd give it to you.

Only thing, I'm worried about is that automating the replacement, will lead to people not carefully checking when they update and the script has changed. Say, docopt.sh, now also uses `grep` after an update. As is the package will build and it will keep on working for most people, as long as they have `grep` in their path. For those that don't or those that have aliased a replacement, such as `rg` or `ag`, it might lead to subtle, hard to spot bugs. But resholve would have the same problem and a patch file would have to deal with changing store paths of the dependencies (awk and sed). So yeah, I'll have to live with some belly ache, beats not having `docopts.sh`.

Edit: Forgot it does depend on `grep` already, but you know what I mean. Lets pretend it was new for this post.
