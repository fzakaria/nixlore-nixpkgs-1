From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Wed, 02 Apr 2025 15:07:36 +0000
Message-ID: <395486.c2772896269@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486#issuecomment-2772896269
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it wouldn't make more sense to have this in the `postBuild` phase? (but then the `substituteInPlace` would need to move there as well I suppose). Might be worth an experiment but otherwise this is LGTM.

Hmm... I just tried to move everything to a postBuild phase now and it seems that the file bytesize.py doesn’t exist at the expected path during the build, which is causing the substituteInPlace command to fail.

```sh
Can't list '/nix/store/4v8wyyxig7rg85fdzdhfgycrzl7ama31-libbytesize-2.11/lib/python3.12/site-packages/bytesize'
substitute(): ERROR: file '/nix/store/4v8wyyxig7rg85fdzdhfgycrzl7ama31-libbytesize-2.11/lib/python3.12/site-packages/bytesize/bytesize.py' does not exist
error: builder for '/nix/store/hvi4vcd5qgfr54yz5qaydxp27j4lljdb-libbytesize-2.11.drv' failed with exit code 1
```
I tried to list the contents of the output in a postBuild step but it still same `No such file or directory`. I can't seem to figure out why this is happening yet
