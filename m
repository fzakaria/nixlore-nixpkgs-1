From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebase-tools
Date: Fri, 03 Jan 2025 19:59:19 +0000
Message-ID: <369813.c2569746729@nixpkgs.nixlore.dev>
In-Reply-To: <369813@nixpkgs.nixlore.dev>
References: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813#issuecomment-2569746729
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if I am missing something, but I fixed the issue by running `npm update nan` which bumped the version of `nan` in the lockfile to a version that supports `nodejs_22`.

Oooh, nice trick! I'm leery of hacking the lockfile as a fix, but it's a great trick for local copies.

> Also I tried `fetchpatch`-ing the upstream PR, but it did not seem to fix it (I don't know why)

~~EDIT: I reproduced what you said. It looks like the caching mechanism is making trouble. I'm trying adding `nan` at the top level.~~

EDIT 2: Nope, it was an embedded older version of `ajv`. Overriding `nan` globally was the fix. 

~~I have a copy of the upstream patch stored and I'm thinking of just using it while we wait for next release. (There's a holiday backlog of PRs to be merged, so this may be the answer.)~~ We have the upstream patch!
