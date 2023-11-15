From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Wed, 15 Nov 2023 21:40:08 +0000
Message-ID: <267682.c1813302850@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1813302850
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if indeed `hledger` changed between the commits pointed out in my initial post.

The following command produces a roughly 400 line diff.
```sh
diff \
    <(nix run flake:nixpkgs/c2f3ec724ca79b02b9aaf3b33ea8a47c47a424c4#hledger -- print -f test.ledger --forecast -O json) \
    <(nix run flake:nixpkgs/358cf64673eac99324857a186bf0b514febcd4e9#hledger -- print -f test.ledger --forecast -O json)
```
This is a reconstruction of the command used in the failing test to generate the ledger to edit.

@maralorn, @sternenseemann do you have an idea?
