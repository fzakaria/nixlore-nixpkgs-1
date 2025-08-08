From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Fri, 08 Aug 2025 09:01:23 +0000
Message-ID: <411958.c3167101353@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3167101353
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther so, I needed a slightly longer timeslot for this because just doing `nix-build --option sandbox false` was inconclusive: the machine in question has auto-allocate-uids enabled and I'm pretty sure that this is the reason why the tests then failed early with

```
Running in no-clean mode.  Mistakes will not be cleaned up.
initdb: could not look up effective user ID 872415232: user does not exist
```

Now, I'm not an administrator or trusted user, so I can't do much about it. Instead, I decided to look a bit deeper into the problem:

* the NUMA nodes are determined using `numactl`/`libnuma` which in turn queries sysfs. I confirmed that this portion is not available in the sandbox which is probably the reason why numactl claims to have no nodes.
* The codepath that threw an error is the following: https://github.com/postgres/postgres/blob/85ccd7e30a6dd378e025a918916f7b1d72004001/src/backend/storage/ipc/shmem.c#L693-L707

  To me this reads as if they check on which node the page in question actually is. And the fact that this is on another NUMA node isn't hidden here which confuses postgres because it gets a node with ID=1.

Does that sound reasonable? You're most likely more experienced with the codebase, so a little sanity check might help.

My suggestion is:
* if you confirm my assessment, I'd retract the upstream bug report.
* given this is clearly a sandbox thing, we should enable NUMA support and skip the test-case.
* although the answer will probably be won't fix, it might make sense to file a bug against CppNix/Lix for this.
