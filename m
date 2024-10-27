From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sun, 27 Oct 2024 13:39:03 +0000
Message-ID: <348588.c2440028237@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2440028237
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a test, which I think works well. (edit: never mind, I will try to fix it and make it non-flaky)

```shell
# run once first as --check needs it
nix-build -A nixosTests.swapspace
for i in {1..30}; do echo $i > run; nix-build -A nixosTests.swapspace --check || break; done
```

It ensures that swapspace is up, also tests that swapspace works properly, along with its space reclaim feature (`-e` flag).
I had to do a memory stress test, and it thus might fail rarely if oom kills the whole thing.
In my local machine it failed only after 25 successful runs. `cat run` in the above command basically.

fixup! commit is for review, will rebase after approval. (fixup! is a new concept to me, I like it)
